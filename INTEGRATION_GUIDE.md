# Phoenix VPN — Integration Guide (Upstream Hooks)

This kit is designed as a clean overlay on top of [`armanlife/arman-vpn-client`](https://github.com/armanlife/arman-vpn-client).
GitHub Actions clones the upstream repo automatically during CI builds, OR you can fork `armanlife/arman-vpn-client` and copy these files directly into your fork.

## 1. Go Core Hook (`core/`)
In your fork's core startup (where `dataDir` is initialized in `core/cmd/arman-vpn-core/main.go`):

```go
import "github.com/armanlife/arman-vpn-client/core/internal/phoenixpool"

// Before loading accounts from disk:
if _, err := phoenixpool.BootstrapAccounts(dataDir); err != nil {
    log.Printf("phoenix pool bootstrap warning: %v", err)
}
```

In your account rotation / selection logic:

```go
selected, err := phoenixpool.PickRandomActive(states, lastExhaustedID, phoenixpool.DefaultReserveBytes)
```

- Uses `crypto/rand` so connections spread randomly across all active accounts with remaining quota (leaves a 250 MB safety margin by default).
- Exposes only anonymized node counts via `phoenixpool.PublicPoolStatus(...)` — never emails or tokens.

## 2. Flutter UI Hook (`app/`)
1. Apply `PhoenixTheme.build(isPersian: isPersian)` inside `MaterialApp`.
2. Replace the navigation bar destinations so only **3 tabs** remain:
   - `Home` (`PhoenixHomeScreen`)
   - `Servers` (existing server list screen styled with `PhoenixGlassCard`)
   - `Settings` (existing settings screen styled with `PhoenixGlassCard`)
   - **Remove** the `Accounts` / `Add Account` tab and any login prompts.
3. Pass `onToggleConnect`, `onOpenServers`, `onRotateNode`, `onToggleLanguage`, and `onOpenSettings` from your existing VPN state controller into `PhoenixHomeScreen`.

## 3. Fonts (Optional)
For crisp Persian typography inside the Windows app, add `Vazirmatn` (`.ttf`) and `Inter` (`.ttf`) under `app/assets/fonts/` and register them in `app/pubspec.yaml`.

## 4. Future Android Build
Because both the Go core (`core/internal/phoenixpool`) and Flutter UI (`app/lib/theme`, `widgets`, `l10n`, `screens`) are cross-platform, you can add a `.github/workflows/build-android.yml` later using the same `PHOENIX_ACCOUNTS_ZIP_B64` secret and `flutter build apk --release`.
