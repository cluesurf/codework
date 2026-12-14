fn find_city(code: str) -> Option<str> {
    if code == "BKY" {
        return Some("Berkeley");
    }
    return None;
}

fn resolve_city(code: str) -> str {
    match find_city(code) {
        Some(name) => { return name; }
        None => { return "unknown"; }
    }
}
