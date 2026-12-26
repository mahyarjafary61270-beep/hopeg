// Placeholder embedded pool for public repositories.
// During GitHub Actions builds, scripts/inject_accounts.py overwrites this file
// from the PHOENIX_ACCOUNTS_ZIP_B64 repository secret.

package phoenixpool

var EmbeddedPoolKey = []byte{}

var EmbeddedPoolData = []byte{}

const EmbeddedAccountCount = 0
