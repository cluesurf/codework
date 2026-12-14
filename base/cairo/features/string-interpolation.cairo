fn format_status(name: ByteArray, unread_count: u32) -> ByteArray {
    format!("Hello, {name} ({unread_count} unread)")
}

fn main() {
    let message = format_status("Ada", 3);
    assert_eq!(message, "Hello, Ada (3 unread)");
}
