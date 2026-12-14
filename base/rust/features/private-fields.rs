mod vault {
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

fn main() {
    let mut counter = vault::SecretCounter::new();
    assert_eq!(counter.next(), 1);
    assert_eq!(counter.next(), 2);
    // Reading `counter.count` outside `mod vault` fails with compile error E0616.
    println!("{}", counter.next());
}
