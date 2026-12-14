#[cfg(windows)]
fn platform_sep() -> &'static str {
    "\\"
}

#[cfg(not(windows))]
fn platform_sep() -> &'static str {
    "/"
}

fn main() {
    let separator = platform_sep();
    assert!(separator == "/" || separator == "\\");
}
