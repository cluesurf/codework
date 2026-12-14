fn format_port(port: Option<u16>) -> String {
    if let Some(number) = port {
        format!(":{number}")
    } else {
        String::from("default")
    }
}

fn main() {
    assert_eq!(format_port(Some(8080)), ":8080");
    assert_eq!(format_port(None), "default");
}
