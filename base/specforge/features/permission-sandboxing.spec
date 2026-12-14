spec "sandbox-policy" {
  version "0.1.0"
}

use "@specforge/security"

type capability "Explicit sandbox permission grant" {
  status verified
}

behavior load_local_config "Read ./config.json while denying outbound network access" {
  status   verified
  contract "Grants allow-read=./config.json; omits allow-net so https://example.com fails"
  types    [capability]

  verify unit "reads ./config.json cleanly"
  verify unit "blocks outbound request to https://example.com"
}
