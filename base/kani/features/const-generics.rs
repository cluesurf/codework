struct FixedVec<T, const N: usize>([T; N]);

impl<T, const N: usize> FixedVec<T, N> {
    const fn len(&self) -> usize {
        N
    }

    fn head(&self) -> &T {
        const { assert!(N > 0, "FixedVec must be non-empty") }
        &self.0[0]
    }
}

#[kani::proof]
fn verify_const_generics() {
    let vector = FixedVec([1, 2, 3]);
    assert_eq!(vector.len(), 3);
    assert_eq!(*vector.head(), 1);
}
