use core::iter::Iterator;

#[derive(Drop)]
struct OddSquareIter { source: Span<u32>, index: usize }

impl OddSquareIterator of Iterator<OddSquareIter> {
    type Item = u32;
    fn next(ref self: OddSquareIter) -> Option<u32> {
        while self.index < self.source.len() {
            let value = *self.source.at(self.index);
            self.index += 1;
            if value % 2 == 1 { return Option::Some(value * value); }
        };
        Option::None
    }
}

fn odd_square_sum(values: Span<u32>) -> u32 {
    let mut iter = OddSquareIter { source: values, index: 0 };
    let mut total: u32 = 0;
    while let Option::Some(squared) = iter.next() {
        total += squared;
    };
    total
}

fn main() {
    assert_eq!(odd_square_sum(array![1_u32, 2, 3, 4, 5].span()), 35);
}
