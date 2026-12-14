struct Pair {
    title: String,
    count: i32,
}

#[kani::proof]
fn verify_partial_moves() {
    let pair = Pair {
        title: String::from("note"),
        count: 3,
    };
    let owned_title = pair.title;
    // Reading `pair.title` or moving `pair` now fails compilation (E0382),
    // while unaffected field `pair.count` remains readable.
    assert_eq!(owned_title, "note");
    assert_eq!(pair.count, 3);
}
