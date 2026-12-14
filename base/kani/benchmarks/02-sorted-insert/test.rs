mod code;

use code::*;

#[kani::proof]
#[kani::unwind(10)]
fn verify_insert_sorted_and_membership() {
    let length: usize = kani::any();
    kani::assume(length < CAPACITY);

    let items: [i32; CAPACITY] = kani::any();
    let buffer = SortedBuffer { items, length };
    kani::assume(is_sorted(&buffer));

    let x: i32 = kani::any();
    let y: i32 = kani::any();

    let updated = insert_sorted(x, &buffer);

    assert_eq!(updated.length, buffer.length + 1);
    assert!(is_sorted(&updated));
    assert!(contains_value(&updated, x));
    assert_eq!(
        contains_value(&updated, y),
        y == x || contains_value(&buffer, y)
    );
}

fn main() {}
