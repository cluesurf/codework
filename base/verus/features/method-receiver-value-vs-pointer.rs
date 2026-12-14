use vstd::prelude::*;

verus! {

#[derive(Clone, Copy)]
pub struct Counter {
    pub count: u32,
}

impl Counter {
    pub fn increment_copy(mut self) -> (result: u32)
        requires
            self.count < u32::MAX,
        ensures
            result == self.count + 1,
    {
        self.count = self.count + 1;
        self.count
    }

    pub fn increment_in_place(&mut self)
        requires
            old(self).count < u32::MAX,
        ensures
            self.count == old(self).count + 1,
    {
        self.count = self.count + 1;
    }
}

} // verus!

fn main() {
    let mut counter = Counter { count: 0 };
    assert_eq!(counter.increment_copy(), 1);
    assert_eq!(counter.count, 0);
    counter.increment_in_place();
    assert_eq!(counter.count, 1);
}
