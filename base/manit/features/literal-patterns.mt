fn http_label(code: int) -> str {
    match code {
        200 => { return "ok"; }
        404 => { return "not found"; }
        500 => { return "server error"; }
        _ => { return "other"; }
    }
}
