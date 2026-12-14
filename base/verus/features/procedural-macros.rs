// Compiled as a proc-macro crate used alongside Verus crates.
extern crate proc_macro;
use proc_macro::TokenStream;

#[proc_macro_derive(MakeGetters)]
pub fn make_getters(_struct_syntax: TokenStream) -> TokenStream {
    "impl Point {
        pub fn get_x(&self) -> i32 { self.x }
        pub fn get_y(&self) -> i32 { self.y }
    }"
    .parse()
    .unwrap()
}

// Applying `#[derive(MakeGetters)]` on `struct Point { x: i32, y: i32 }`
// generates `Point { x: 3, y: 8 }.get_x() == 3` and `.get_y() == 8`.
