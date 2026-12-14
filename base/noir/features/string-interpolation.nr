fn format_status(name: str<3>, unread_count: u32) -> fmtstr<37, (str<3>, u32)> {
    f"Hello, {name} ({unread_count} unread)"
}

#[test]
fn test_string_interpolation() {
    let status = format_status("Ada", 3);
    println(status);
}
