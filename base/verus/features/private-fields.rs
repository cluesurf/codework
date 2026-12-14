use vstd::prelude::*;

mod secret_counter {
    use vstd::prelude::*;

    verus! {

    pub struct SecretCounter {
        count: u64,
    }

    impl SecretCounter {
        pub closed spec fn view_count(&self) -> nat {
            self.count as nat
        }

        pub fn new() -> (counter: Self)
            ensures
                counter.view_count() == 0,
        {
            SecretCounter { count: 0 }
        }

        pub fn next(&mut self) -> (value: u64)
            requires
                old(self).view_count() < u64::MAX,
            ensures
                self.view_count() == old(self).view_count() + 1,
                value as nat == self.view_count(),
        {
            self.count = self.count + 1;
            self.count
        }
    }

    } // verus!
}

fn main() {
    let mut counter = secret_counter::SecretCounter::new();
    assert_eq!(counter.next(), 1);
    assert_eq!(counter.next(), 2);
    // Reading `counter.count` here fails compilation (E0616: field `count` is private).
}
