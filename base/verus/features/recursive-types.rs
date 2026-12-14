use vstd::prelude::*;

verus! {

pub enum IntList {
    Empty,
    Cons(i64, Box<IntList>),
}

pub open spec fn spec_sum_list(list: IntList) -> int
    decreases list,
{
    match list {
        IntList::Empty => 0,
        IntList::Cons(head, tail) => head + spec_sum_list(*tail),
    }
}

pub open spec fn list_len(list: IntList) -> nat
    decreases list,
{
    match list {
        IntList::Empty => 0,
        IntList::Cons(_, tail) => 1 + list_len(*tail),
    }
}

pub open spec fn all_bounded(list: IntList) -> bool
    decreases list,
{
    match list {
        IntList::Empty => true,
        IntList::Cons(head, tail) => -1_000 <= head <= 1_000 && all_bounded(*tail),
    }
}

pub fn sum_list(list: &IntList) -> (total: i64)
    requires
        all_bounded(*list),
        list_len(*list) <= 1_000,
    ensures
        total as int == spec_sum_list(*list),
        -1_000 * list_len(*list) <= total <= 1_000 * list_len(*list),
    decreases list,
{
    match list {
        IntList::Empty => 0,
        IntList::Cons(head, tail) => *head + sum_list(tail),
    }
}

} // verus!

fn main() {
    let list = IntList::Cons(
        1,
        Box::new(IntList::Cons(2, Box::new(IntList::Cons(3, Box::new(IntList::Empty))))),
    );
    assert_eq!(sum_list(&list), 6);
    assert_eq!(sum_list(&IntList::Empty), 0);
}
