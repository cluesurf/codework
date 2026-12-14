fn format_port(maybe_port: Option<u16>) -> ByteArray {
    if let Option::Some(port) = maybe_port {
        format!(":{port}")
    } else {
        "default"
    }
}

fn main() {
    assert_eq!(format_port(Option::Some(8080)), ":8080");
    assert_eq!(format_port(Option::None), "default");
}
