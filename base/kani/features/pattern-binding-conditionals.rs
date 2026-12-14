fn format_port(port: Option<u16>) -> String {
    if let Some(number) = port {
        format!(":{number}")
    } else {
        String::from("default")
    }
}

#[kani::proof]
fn verify_pattern_binding_conditionals() {
    assert_eq!(format_port(Some(8080)), ":8080");
    assert_eq!(format_port(None), "default");
}
