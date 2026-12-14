fn format_status(name: &str, unread_count: usize) -> String {
    format!("Hello, {name} ({unread_count} unread)")
}

fn main() {
    let status = format_status("Ada", 3);
    assert_eq!(status, "Hello, Ada (3 unread)");
    println!("{status}");
}
