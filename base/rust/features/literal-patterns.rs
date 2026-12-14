fn http_label(code: u16) -> &'static str {
    match code {
        200 => "ok",
        404 => "not_found",
        500 => "server_error",
        _ => "other",
    }
}

fn main() {
    println!("{} {} {}", http_label(200), http_label(404), http_label(418));
}
