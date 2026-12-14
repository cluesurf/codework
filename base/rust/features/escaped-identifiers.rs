fn read_escaped() -> &'static str {
    let r#type = "widget";
    r#type
}

fn main() {
    println!("{}", read_escaped());
}
