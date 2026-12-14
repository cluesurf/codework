fn resolve_port(raw: &str) -> u16 {
    'cfg: {
        if raw.is_empty() {
            break 'cfg 8080;
        }
        raw.parse::<u16>().unwrap_or(8080)
    }
}

fn main() {
    println!("{} {}", resolve_port(""), resolve_port("9000"));
}
