fn main() {
    let quoted = r##"she said "it's #ok#""##;
    println!("{quoted} ({})", quoted.len());
}
