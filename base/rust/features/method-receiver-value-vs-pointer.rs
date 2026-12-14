#[derive(Copy, Clone)]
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

fn main() {
    let mut counter = Counter { count: 0 };
    let _ = counter.increment_copy();
    let after_copy = counter.count;
    counter.increment_in_place();
    println!("{after_copy} {}", counter.count);
}
