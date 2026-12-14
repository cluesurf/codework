use prusti_contracts::*;

#[invariant(self.balance >= 0)]
pub struct Account {
    balance: i32,
}

impl Account {
    #[requires(initial >= 0)]
    #[ensures(result.balance == initial)]
    pub fn new(initial: i32) -> Self {
        Self { balance: initial }
    }

    #[requires(amount >= 0 && self.balance <= i32::MAX - amount)]
    #[ensures(self.balance == old(self.balance) + amount)]
    pub fn deposit(&mut self, amount: i32) {
        self.balance += amount;
    }

    #[requires(amount >= 0 && amount <= self.balance)]
    #[ensures(self.balance == old(self.balance) - amount)]
    pub fn withdraw(&mut self, amount: i32) {
        self.balance -= amount;
    }
}

fn main() {
    let mut account = Account::new(10);
    account.withdraw(4);
    assert_eq!(account.balance, 6);
}
