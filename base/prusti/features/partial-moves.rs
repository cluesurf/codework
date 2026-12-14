struct Pair {
    title: String,
    count: i32,
}

fn main() {
    let pair = Pair { title: String::from("note"), count: 3 };
    let owned_title = pair.title;
    assert_eq!(owned_title, "note");
    assert_eq!(pair.count, 3);
    // Reading `pair.title` or the whole `pair` fails compilation (E0382).
}
