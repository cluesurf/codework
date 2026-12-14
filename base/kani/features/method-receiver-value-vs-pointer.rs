#[derive(Clone, Copy)]
struct Counter {
    count: i32,
}

impl Counter {
    fn increment_copy(mut self) -> i32 {
        self.count += 1;
        self.count
    }

    fn increment_in_place(&mut self) {
        self.count += 1;
    }
}

#[kani::proof]
fn verify_method_receivers() {
    let mut counter = Counter { count: 0 };
    assert_eq!(counter.increment_copy(), 1);
    assert_eq!(counter.count, 0);

    counter.increment_in_place();
    assert_eq!(counter.count, 1);
}
