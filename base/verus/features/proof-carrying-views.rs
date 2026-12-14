use vstd::prelude::*;
use vstd::simple_pptr::{PPtr, PointsTo};

verus! {

pub fn swap_ptr(
    p1: PPtr<i32>,
    p2: PPtr<i32>,
    Tracked(perm1): Tracked<&mut PointsTo<i32>>,
    Tracked(perm2): Tracked<&mut PointsTo<i32>>,
)
    requires
        old(perm1).pptr() == p1.id(),
        old(perm2).pptr() == p2.id(),
        old(perm1).is_init(),
        old(perm2).is_init(),
    ensures
        perm1.pptr() == p1.id(),
        perm2.pptr() == p2.id(),
        perm1.is_init(),
        perm2.is_init(),
        perm1.value() == old(perm2).value(),
        perm2.value() == old(perm1).value(),
{
    let v1 = p1.take(Tracked(&mut *perm1));
    let v2 = p2.take(Tracked(&mut *perm2));
    p1.put(Tracked(&mut *perm1), v2);
    p2.put(Tracked(&mut *perm2), v1);
}

pub fn run_swap() -> (pair: (i32, i32))
    ensures
        pair == (9, 3),
{
    let (p1, Tracked(mut perm1)) = PPtr::<i32>::new(3);
    let (p2, Tracked(mut perm2)) = PPtr::<i32>::new(9);
    swap_ptr(p1, p2, Tracked(&mut perm1), Tracked(&mut perm2));
    let a = p1.into_inner(Tracked(perm1));
    let b = p2.into_inner(Tracked(perm2));
    (a, b)
}

} // verus!

fn main() {
    assert_eq!(run_swap(), (9, 3));
}
