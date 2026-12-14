struct FixedVec<T, let N: u32> {
    data: [T; N],
}

impl<T, let N: u32> FixedVec<T, N> {
    fn len(self) -> u32 {
        N
    }

    fn head(self) -> T {
        assert(N > 0);
        self.data[0]
    }
}

#[test]
fn test_const_generics() {
    let numbers: FixedVec<u32, 3> = FixedVec { data: [1, 2, 3] };
    assert_eq(numbers.len(), 3);
    assert_eq(numbers.head(), 1);
}
