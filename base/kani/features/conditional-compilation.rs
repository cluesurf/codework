#[cfg(windows)]
fn platform_sep() -> &'static str {
    "\\"
}

#[cfg(not(windows))]
fn platform_sep() -> &'static str {
    "/"
}

#[kani::proof]
fn verify_conditional_compilation() {
    if cfg!(windows) {
        assert_eq!(platform_sep(), "\\");
    } else {
        assert_eq!(platform_sep(), "/");
    }
}
