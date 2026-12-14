use std::cell::Cell;

struct HitCounter {
    count: Cell<u32>,
}

fn record_hit(counter: &HitCounter) {
    counter.count.set(counter.count.get() + 1);
}

fn main() {
    let counter = HitCounter { count: Cell::new(0) };
    record_hit(&counter);
    record_hit(&counter);
    println!("{}", counter.count.get());
}
