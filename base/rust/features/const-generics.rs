struct FixedVec<T, const N: usize> {
    data: [T; N],
}

impl<T, const N: usize> FixedVec<T, N> {
    fn len(&self) -> usize {
        N
    }

    fn head(&self) -> Option<&T> {
        self.data.first()
    }
}

fn main() {
    let v = FixedVec { data: [1, 2, 3] };
    println!("len={} head={:?}", v.len(), v.head());
}
