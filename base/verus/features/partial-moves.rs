use vstd::prelude::*;

verus! {

pub struct Pair {
    pub title: Vec<u8>,
    pub count: i32,
}

pub fn take_title_keep_count(pair: Pair) -> (result: (usize, i32))
    ensures
        result.0 == pair.title@.len(),
        result.1 == pair.count,
{
    let owned_title = pair.title;
    // `pair.count` remains readable after moving `pair.title`, while `pair.title`
    // and whole-struct reads of `pair` fail compilation (E0382).
    (owned_title.len(), pair.count)
}

} // verus!

fn main() {
    let pair = Pair { title: b"note".to_vec(), count: 3 };
    assert_eq!(take_title_keep_count(pair), (4, 3));
}
