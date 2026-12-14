extern crate proc_macro;
use proc_macro::TokenStream;

#[proc_macro_derive(MakeGetters)]
pub fn make_getters(_input: TokenStream) -> TokenStream {
    "impl Point {
        pub fn get_x(&self) -> i32 { self.x }
        pub fn get_y(&self) -> i32 { self.y }
    }"
    .parse()
    .unwrap()
}
// Usage: #[derive(MakeGetters)] struct Point { x: i32, y: i32 }
// Point { x: 3, y: 8 }.get_y() -> 8
