#[cfg(target_os = "windows")]
fn platform_sep() -> &'static str {
    "\\"
}

#[cfg(not(target_os = "windows"))]
fn platform_sep() -> &'static str {
    "/"
}

fn main() {
    println!("{}", platform_sep());
}
