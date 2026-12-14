use vstd::prelude::*;

verus! {

pub struct Account {
    pub id: u64,
}

pub struct Customer {
    pub id: u64,
}

pub fn account_id(account: Account) -> (id: u64)
    ensures
        id == account.id,
{
    account.id
}

} // verus!

pub fn close_account(account: Account) -> String {
    format!("closed-{}", account_id(account))
}

fn main() {
    assert_eq!(close_account(Account { id: 1 }), "closed-1");
    // Passing `Customer { id: 1 }` to `close_account` fails nominal type checking.
}
