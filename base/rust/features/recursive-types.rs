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

fn main() {
    use IntList::{Cons, Empty};
    let numbers = Cons(1, Box::new(Cons(2, Box::new(Cons(3, Box::new(Empty))))));
    assert_eq!(sum_list(&numbers), 6);
    assert_eq!(sum_list(&Empty), 0);
    println!("{} {}", sum_list(&numbers), sum_list(&Empty));
}
