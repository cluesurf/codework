#[derive(Copy, Drop)]
struct FixedVec<T, const N: usize> {
    data: [T; N],
}

#[generate_trait]
impl FixedVecImpl<T, const N: usize, +Copy<T>, +Drop<T>> of FixedVecTrait<T, N> {
    fn len(self: @FixedVec<T, N>) -> usize {
        N
    }

    fn head(self: @FixedVec<T, N>) -> Option<T> {
        let span = self.data.span();
        if span.len() == 0 {
            Option::None
        } else {
            Option::Some(*span.at(0))
        }
    }
}

fn main() {
    let vector = FixedVec { data: [1_u32, 2, 3] };
    assert_eq!(vector.len(), 3);
    assert_eq!(vector.head(), Option::Some(1));
}
