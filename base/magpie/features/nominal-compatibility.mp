module types.nominal
exports { @close_account, @main }
imports { }
digest "0000000000000000"

struct TAccount { id: i64 }
struct TCustomer { id: i64 }

fn @close_account(account: TAccount) -> i64 {
bb0:
  %id: i64 = getfield { obj=%account, field=id }
  ret %id
}

fn @main() -> i64 {
bb0:
  %acc: TAccount = new TAccount { id=const.i64 1 }
  // Passing TCustomer { id=1 } is rejected at compile time
  %closed: i64 = call @close_account { account=%acc }
  ret %closed
}
