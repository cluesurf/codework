fn http_label(code: u16) -> &'static str {
    match code {
        200 => "ok",
        404 => "not_found",
        500 => "server_error",
        _ => "other",
    }
}

#[kani::proof]
fn verify_literal_patterns() {
    assert_eq!(http_label(200), "ok");
    assert_eq!(http_label(404), "not_found");
    assert_eq!(http_label(500), "server_error");
    assert_eq!(http_label(418), "other");
}
