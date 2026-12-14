// Embeds `version.txt` (containing "1.4.0") into the binary at compile time.
const VERSION_TEXT: &str = include_str!("version.txt");

fn embedded_version_text() -> &'static str {
    VERSION_TEXT.trim()
}

fn main() {
    let version = embedded_version_text();
    println!("{version} bytes={}", version.len());
}
