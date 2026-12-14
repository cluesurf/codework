enum IntList {
    Empty,
    Cons(i32, Box<IntList>),
}

fn sum_list(list: &IntList) -> i32 {
    match list {
        IntList::Empty => 0,
        IntList::Cons(head, tail) => head + sum_list(tail),
    }
}

#[kani::proof]
#[kani::unwind(5)]
fn verify_recursive_types() {
    let list = IntList::Cons(
        1,
        Box::new(IntList::Cons(2, Box::new(IntList::Cons(3, Box::new(IntList::Empty))))),
    );
    assert_eq!(sum_list(&list), 6);
    assert_eq!(sum_list(&IntList::Empty), 0);
}
