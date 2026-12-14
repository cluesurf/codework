// Custom ledger dialect block interpreting domain-specific operations
module {
  func.func @run_ledger() -> i32 {
    %balance = "ledger.run"() ({
      %0 = "ledger.init"() {value = 0 : i32} : () -> i32
      %1 = "ledger.add"(%0) {amount = 10 : i32} : (i32) -> i32
      %2 = "ledger.subtract"(%1) {amount = 3 : i32} : (i32) -> i32
      %3 = "ledger.add"(%2) {amount = 5 : i32} : (i32) -> i32
      "ledger.yield"(%3) : (i32) -> ()
    }) : () -> i32
    return %balance : i32
  }
}
