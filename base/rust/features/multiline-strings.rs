fn main() {
    let address = "Line 1
Line 2";
    let lines: Vec<&str> = address.lines().collect();
    assert_eq!(lines.len(), 2);
    assert_eq!(lines, vec!["Line 1", "Line 2"]);
    println!("{address}");
}
