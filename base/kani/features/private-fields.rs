mod encapsulation {
    pub struct SecretCounter {
        count: u32,
    }

    impl SecretCounter {
        pub fn new() -> Self {
            Self { count: 0 }
        }

        pub fn next(&mut self) -> u32 {
            self.count += 1;
            self.count
        }
    }
}

#[kani::proof]
fn verify_private_fields() {
    let mut counter = encapsulation::SecretCounter::new();
    // Accessing `counter.count` here fails compilation (E0616: field is private).
    assert_eq!(counter.next(), 1);
    assert_eq!(counter.next(), 2);
}
