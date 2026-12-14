use core::dict::{Felt252Dict, Felt252DictTrait};

fn main() {
    let mut scores: Felt252Dict<u32> = Default::default();
    scores.insert('ada', 95);
    scores.insert('lin', 88);
    scores.insert('sam', 91);

    scores.insert('lin', 92);

    assert_eq!(scores.get('lin'), 92);
    assert_eq!(scores.get('ada'), 95);
}
