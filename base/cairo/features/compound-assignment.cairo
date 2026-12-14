use core::dict::{Felt252Dict, Felt252DictTrait};

fn get_index(ref call_counter: u32) -> felt252 {
    call_counter += 1;
    1
}

fn bump_slot(ref counts: Felt252Dict<u32>, ref call_counter: u32) {
    let index = get_index(ref call_counter);
    let mut slot = counts.get(index);
    slot += 5;
    counts.insert(index, slot);
}

fn main() {
    let mut counts: Felt252Dict<u32> = Default::default();
    counts.insert(0, 10);
    counts.insert(1, 20);

    let mut call_counter: u32 = 0;
    bump_slot(ref counts, ref call_counter);

    assert_eq!(counts.get(0), 10);
    assert_eq!(counts.get(1), 25);
    assert_eq!(call_counter, 1);
}
