struct Pair {
    title: String,
    count: u32,
}

fn main() {
    let pair = Pair { title: String::from("note"), count: 3 };
    let owned_title = pair.title;
    // Reading `pair.title` or `pair` fails to compile, while `pair.count` remains valid.
    println!("{owned_title} {}", pair.count);
}
