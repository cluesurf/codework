// Build shared library: rustc --crate-type cdylib -O dynamic-shared-library-export.rs
#[unsafe(no_mangle)]
pub extern "C" fn multiply_values(a: i32, b: i32) -> i32 {
    a * b
}
