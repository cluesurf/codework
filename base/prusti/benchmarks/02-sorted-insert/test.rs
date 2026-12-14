mod code;

use code::*;
use prusti_contracts::*;

fn verify_sorted_insert() {
    let sample = SortedBuffer {
        items: [1, 4, 7, 0, 0, 0, 0, 0],
        length: 3,
    };

    let updated = insert_sorted(5, &sample);
    prusti_assert!(is_sorted(&updated));
    prusti_assert!(updated.length == 4);
    prusti_assert!(contains_value(&updated, 5));
    prusti_assert!(contains_value(&updated, 4));
}

fn main() {
    verify_sorted_insert();
}
