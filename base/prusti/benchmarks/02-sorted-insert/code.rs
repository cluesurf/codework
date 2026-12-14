use prusti_contracts::*;

pub struct SortedBuffer {
    pub items: [i32; 8],
    pub length: usize,
}

#[pure]
#[requires(buffer.length <= 8)]
pub fn is_sorted(buffer: &SortedBuffer) -> bool {
    forall(|i: usize, j: usize| (i < j && j < buffer.length) ==> buffer.items[i] <= buffer.items[j])
}

#[pure]
#[requires(buffer.length <= 8)]
pub fn contains_value(buffer: &SortedBuffer, value: i32) -> bool {
    exists(|i: usize| i < buffer.length && buffer.items[i] == value)
}

#[requires(buffer.length < 8)]
#[requires(is_sorted(buffer))]
#[ensures(result.length == buffer.length + 1)]
#[ensures(is_sorted(&result))]
#[ensures(contains_value(&result, x))]
#[ensures(forall(|y: i32| contains_value(&result, y) == (y == x || contains_value(buffer, y))))]
pub fn insert_sorted(x: i32, buffer: &SortedBuffer) -> SortedBuffer {
    let mut output = SortedBuffer {
        items: [0; 8],
        length: buffer.length + 1,
    };

    let mut split: usize = 0;
    while split < buffer.length && buffer.items[split] < x {
        body_invariant!(split <= buffer.length);
        body_invariant!(forall(|k: usize| k < split ==> buffer.items[k] < x));
        body_invariant!(forall(|k: usize| k < split ==> output.items[k] == buffer.items[k]));
        output.items[split] = buffer.items[split];
        split += 1;
    }

    output.items[split] = x;

    let mut index: usize = split;
    while index < buffer.length {
        body_invariant!(split <= index && index <= buffer.length);
        body_invariant!(forall(|k: usize| k < split ==> output.items[k] == buffer.items[k]));
        body_invariant!(output.items[split] == x);
        body_invariant!(forall(|k: usize| (split <= k && k < index) ==> output.items[k + 1] == buffer.items[k]));
        output.items[index + 1] = buffer.items[index];
        index += 1;
    }

    output
}
