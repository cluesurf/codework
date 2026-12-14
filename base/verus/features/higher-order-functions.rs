use vstd::prelude::*;

verus! {

pub fn apply_twice<F: Fn(i32) -> i32>(func: F, value: i32) -> (result: i32)
    requires
        func.requires((value,)),
        forall|mid: i32| func.ensures((value,), mid) ==> func.requires((mid,)),
    ensures
        exists|mid: i32| func.ensures((value,), mid) && func.ensures((mid,), result),
{
    let mid = func(value);
    func(mid)
}

pub fn verify_examples() -> (results: (i32, i32))
    ensures
        results == (10, 12),
{
    let add_three = |x: i32| -> (r: i32) requires x <= 100 ensures r == x + 3 { x + 3 };
    let double_it = |x: i32| -> (r: i32) requires x <= 100 ensures r == x * 2 { x * 2 };
    (apply_twice(add_three, 4), apply_twice(double_it, 3))
}

} // verus!

fn main() {
    assert_eq!(verify_examples(), (10, 12));
}
