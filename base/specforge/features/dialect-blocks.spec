spec "ledger-dialect" {
  version "0.1.0"
}

use "@specforge/finance"

type ledger_entry "Custom dialect instruction: add N or subtract N" {
  status verified
}

behavior run_ledger "Interpret [add 10, subtract 3, add 5] under ledger rules" {
  status   verified
  contract "Evaluates sequence [add 10, subtract 3, add 5] to balance 12"
  types    [ledger_entry]

  verify unit "returns final balance 12"
}
