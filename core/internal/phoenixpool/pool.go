// Package phoenixpool manages Phoenix VPN's pre-configured, hidden Firefox Account pool.
//
// Core behavior:
//   - Unpacks the build-time obfuscated account archive into <dataDir>/accounts/
//     only when no managed pool marker exists (or when the embedded pool updates).
//   - Selects an active account with remaining quota using crypto/rand so users
//     are evenly distributed across all healthy accounts instead of exhausting #1.
//   - Never exposes account emails, tokens, or passwords to the UI.
package phoenixpool

import (
	"archive/zip"
	"bytes"
	"crypto/rand"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math/big"
	"os"
	"path/filepath"
	"strings"
)

const (
	// DefaultReserveBytes leaves a small buffer before treating an account as exhausted.
	DefaultReserveBytes int64 = 250 * 1024 * 1024 // 250 MB
	markerFilename            = ".phoenix_pool_hash"
)

// AccountState represents the minimal health/quota snapshot needed for random selection.
type AccountState struct {
	ID         string `json:"id"`
	Active     bool   `json:"active"`
	Disabled   bool   `json:"disabled"`
	UsedBytes  int64  `json:"used_bytes"`
	LimitBytes int64  `json:"limit_bytes"`
}

// HasQuota reports whether the account is enabled and still has usable monthly traffic.
func (a AccountState) HasQuota(reserveBytes int64) bool {
	if !a.Active || a.Disabled {
		return false
	}
	if a.LimitBytes <= 0 {
		// Unknown/unreported limit: treat as eligible until core updates it.
		return true
	}
	return a.UsedBytes < (a.LimitBytes - reserveBytes)
}

// HasEmbeddedPool returns true when CI injected a non-empty account bundle.
func HasEmbeddedPool() bool {
	return len(EmbeddedPoolData) > 0 && len(EmbeddedPoolKey) > 0
}

// DecodePool recovers the raw ZIP bytes from the build-time obfuscated slice.
func DecodePool() ([]byte, error) {
	if !HasEmbeddedPool() {
		return nil, errors.New("phoenixpool: no embedded account pool present")
	}
	out := make([]byte, len(EmbeddedPoolData))
	klen := len(EmbeddedPoolKey)
	for i, b := range EmbeddedPoolData {
		out[i] = b ^ EmbeddedPoolKey[i%klen]
	}
	return out, nil
}

// BootstrapAccounts extracts the embedded pool into dataDir/accounts when needed.
// Safe to call at startup before the upstream core loads accounts.
func BootstrapAccounts(dataDir string) (int, error) {
	if !HasEmbeddedPool() {
		return 0, nil
	}
	accountsDir := filepath.Join(dataDir, "accounts")
	if err := os.MkdirAll(accountsDir, 0o700); err != nil {
		return 0, fmt.Errorf("phoenixpool: mkdir accounts: %w", err)
	}

	rawZip, err := DecodePool()
	if err != nil {
		return 0, err
	}

	sum := sha256.Sum256(rawZip)
	poolHash := hex.EncodeToString(sum[:])
	markerPath := filepath.Join(accountsDir, markerFilename)

	if prev, err := os.ReadFile(markerPath); err == nil && strings.TrimSpace(string(prev)) == poolHash {
		return EmbeddedAccountCount, nil
	}

	zr, err := zip.NewReader(bytes.NewReader(rawZip), int64(len(rawZip)))
	if err != nil {
		return 0, fmt.Errorf("phoenixpool: open embedded zip: %w", err)
	}

	extracted := 0
	for _, f := range zr.File {
		clean := filepath.ToSlash(filepath.Clean(f.Name))
		clean = strings.TrimPrefix(clean, "./")
		clean = strings.TrimPrefix(clean, "accounts/")
		if clean == "" || clean == "." || strings.HasPrefix(clean, "..") || strings.Contains(clean, "__MACOSX") {
			continue
		}

		target := filepath.Join(accountsDir, filepath.FromSlash(clean))
		// Prevent zip-slip outside accountsDir
		rel, err := filepath.Rel(accountsDir, target)
		if err != nil || strings.HasPrefix(rel, "..") {
			continue
		}

		if f.FileInfo().IsDir() {
			if err := os.MkdirAll(target, 0o700); err != nil {
				return extracted, err
			}
			continue
		}

		if err := os.MkdirAll(filepath.Dir(target), 0o700); err != nil {
			return extracted, err
		}
		rc, err := f.Open()
		if err != nil {
			return extracted, err
		}
		dst, err := os.OpenFile(target, os.O_CREATE|os.O_TRUNC|os.O_WRONLY, 0o600)
		if err != nil {
			_ = rc.Close()
			return extracted, err
		}
		_, copyErr := io.Copy(dst, rc)
		_ = rc.Close()
		closeErr := dst.Close()
		if copyErr != nil {
			return extracted, copyErr
		}
		if closeErr != nil {
			return extracted, closeErr
		}
		extracted++
	}

	_ = os.WriteFile(markerPath, []byte(poolHash+"\n"), 0o600)
	return extracted, nil
}

// PickRandomActive selects a cryptographically random active account with remaining quota.
// excludeID prevents picking the account that just hit a limit or transient error.
func PickRandomActive(accounts []AccountState, excludeID string, reserveBytes int64) (AccountState, error) {
	if reserveBytes <= 0 {
		reserveBytes = DefaultReserveBytes
	}

	candidates := make([]AccountState, 0, len(accounts))
	for _, acc := range accounts {
		if excludeID != "" && acc.ID == excludeID {
			continue
		}
		if acc.HasQuota(reserveBytes) {
			candidates = append(candidates, acc)
		}
	}

	// If excluding the current account leaves zero candidates, allow retrying it.
	if len(candidates) == 0 && excludeID != "" {
		for _, acc := range accounts {
			if acc.HasQuota(reserveBytes) {
				candidates = append(candidates, acc)
			}
		}
	}

	if len(candidates) == 0 {
		return AccountState{}, errors.New("phoenixpool: no active accounts with remaining quota")
	}

	idx, err := rand.Int(rand.Reader, big.NewInt(int64(len(candidates))))
	if err != nil {
		return AccountState{}, fmt.Errorf("phoenixpool: crypto/rand failed: %w", err)
	}
	return candidates[idx.Int64()], nil
}

// PublicPoolStatus returns safe, anonymized metrics for the UI (no emails/secrets).
func PublicPoolStatus(accounts []AccountState, reserveBytes int64) string {
	if reserveBytes <= 0 {
		reserveBytes = DefaultReserveBytes
	}
	activeCount := 0
	for _, acc := range accounts {
		if acc.HasQuota(reserveBytes) {
			activeCount++
		}
	}
	payload := map[string]any{
		"total_nodes":  len(accounts),
		"active_nodes": activeCount,
		"selection":    "random",
	}
	b, _ := json.Marshal(payload)
	return string(b)
}
