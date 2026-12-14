use prusti_contracts::*;

#[derive(Clone, Copy)]
struct Counter {
    count: i32,
}

impl Counter {
    #[requires(self.count < i32::MAX)]
    #[ensures(result == old(self.count) + 1)]
    fn increment_copy(mut self) -> i32 {
        self.count += 1;
        self.count
    }

    #[requires(self.count < i32::MAX)]
    #[ensures(self.count == old(self.count) + 1)]
    fn increment_in_place(&mut self) {
        self.count += 1;
    }
}

fn main() {
    let mut counter = Counter { count: 0 };
    assert_eq!(counter.increment_copy(), 1);
    assert_eq!(counter.count, 0);
    counter.increment_in_place();
    assert_eq!(counter.count, 1);
}
