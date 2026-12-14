spec "lint-audit" {
  version "0.1.0"
}

use "@specforge/governance"

behavior audit_target "Flag orphan types, unused definitions, and redundant rules" {
  status   verified
  contract "specforge analyze reports exact spans for unused symbols and redundant checks"

  verify unit "reports lint warnings with source file and line numbers"
}
