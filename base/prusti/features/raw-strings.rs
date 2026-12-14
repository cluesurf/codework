fn main() {
    let raw_path = r"C:\users\ada\notes.txt";
    assert_eq!(raw_path, "C:\\users\\ada\\notes.txt");
    println!("{raw_path}");
}
