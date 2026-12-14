use vstd::prelude::*;

verus! {

pub open spec fn is_sorted(xs: Seq<i64>) -> bool {
    forall|i: int, j: int| 0 <= i < j < xs.len() ==> xs[i] <= xs[j]
}

pub fn insert_sorted(x: i64, xs: &Vec<i64>) -> (result: Vec<i64>)
    requires
        is_sorted(xs@),
    ensures
        is_sorted(result@),
        result@.len() == xs@.len() + 1,
        forall|y: i64| result@.contains(y) <==> (y == x || xs@.contains(y)),
{
    let mut result: Vec<i64> = Vec::with_capacity(xs.len() + 1);
    let mut index: usize = 0;

    while index < xs.len() && xs[index] < x
        invariant
            0 <= index <= xs.len(),
            is_sorted(xs@),
            result@ == xs@.subrange(0, index as int),
            forall|k: int| 0 <= k < index ==> xs@[k] < x,
        decreases xs.len() - index,
    {
        result.push(xs[index]);
        index = index + 1;
    }

    let split: usize = index;
    result.push(x);

    while index < xs.len()
        invariant
            0 <= split <= index <= xs.len(),
            is_sorted(xs@),
            forall|k: int| 0 <= k < split ==> xs@[k] < x,
            split < xs.len() ==> x <= xs@[split as int],
            result@ == xs@.subrange(0, split as int).push(x) + xs@.subrange(split as int, index as int),
        decreases xs.len() - index,
    {
        result.push(xs[index]);
        index = index + 1;
    }

    proof {
        assert(xs@.subrange(0, split as int) + xs@.subrange(split as int, xs@.len() as int) =~= xs@);
        assert forall|y: i64| result@.contains(y) <==> (y == x || xs@.contains(y)) by {
            if result@.contains(y) {
                let pos = choose|pos: int| 0 <= pos < result@.len() && result@[pos] == y;
                if pos < split as int {
                    assert(xs@[pos] == y);
                } else if pos == split as int {
                    assert(y == x);
                } else {
                    assert(xs@[pos - 1] == y);
                }
            }
            if y == x {
                assert(result@[split as int] == x);
            } else if xs@.contains(y) {
                let pos = choose|pos: int| 0 <= pos < xs@.len() && xs@[pos] == y;
                if pos < split as int {
                    assert(result@[pos] == y);
                } else {
                    assert(result@[pos + 1] == y);
                }
            }
        };
    }

    result
}

} // verus!
