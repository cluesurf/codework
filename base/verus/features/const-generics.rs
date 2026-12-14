use vstd::prelude::*;

verus! {

pub struct FixedVec<T, const N: usize> {
    pub items: [T; N],
}

impl<T: Copy, const N: usize> FixedVec<T, N> {
    pub fn len(&self) -> (count: usize)
        ensures
            count == N,
    {
        N
    }

    pub fn head(&self) -> (first: T)
        requires
            N > 0,
        ensures
            first == self.items@[0],
    {
        self.items[0]
    }
}

} // verus!

fn main() {
    let vec = FixedVec { items: [1, 2, 3] };
    assert_eq!(vec.len(), 3);
    assert_eq!(vec.head(), 1);
}
