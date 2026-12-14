use vstd::prelude::*;

verus! {

pub trait Ordered: Copy {
    spec fn le_spec(self, other: Self) -> bool;

    fn is_less_or_equal(self, other: Self) -> (result: bool)
        ensures
            result == self.le_spec(other);
}

impl Ordered for i32 {
    open spec fn le_spec(self, other: i32) -> bool {
        self <= other
    }

    fn is_less_or_equal(self, other: i32) -> (result: bool) {
        self <= other
    }
}

pub fn largest_ordered<T: Ordered>(first: T, second: T) -> (winner: T)
    ensures
        first.le_spec(second) ==> winner == second,
        !first.le_spec(second) ==> winner == first,
{
    if first.is_less_or_equal(second) { second } else { first }
}

} // verus!

pub fn largest<T: Ord>(first: T, second: T) -> T {
    if first >= second { first } else { second }
}

pub struct Token;

fn main() {
    assert_eq!(largest_ordered(7, 12), 12);
    assert_eq!(largest("apple", "pear"), "pear");
    // `largest(Token, Token)` fails compilation because `Token` does not satisfy `Ord`.
    let _token = Token;
}
