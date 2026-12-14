use prusti_contracts::*;

struct FixedVec<T, const N: usize> {
    items: [T; N],
}

impl<T: Copy, const N: usize> FixedVec<T, N> {
    #[pure]
    #[ensures(result == N)]
    fn len(&self) -> usize {
        N
    }

    #[requires(N > 0)]
    fn head(&self) -> T {
        self.items[0]
    }
}

fn main() {
    let values = FixedVec { items: [1, 2, 3] };
    assert_eq!(values.len(), 3);
    assert_eq!(values.head(), 1);
}
