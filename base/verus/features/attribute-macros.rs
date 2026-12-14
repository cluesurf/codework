use vstd::prelude::*;

// In a proc-macro crate, an attribute macro rewrites the annotated item:
// #[proc_macro_attribute]
// pub fn double_result(_attr: TokenStream, item: TokenStream) -> TokenStream
// Verus also uses attribute macros like `#[verifier::external_body]`.

macro_rules! double_result {
    (pub fn $name:ident($($arg:ident: $ty:ty),*) -> $ret:ty $body:block) => {
        pub fn $name($($arg: $ty),*) -> $ret {
            let value: $ret = $body;
            value * 2
        }
    };
}

double_result! {
    pub fn add(a: i32, b: i32) -> i32 {
        a + b
    }
}

verus! {

pub open spec fn doubled_sum(a: int, b: int) -> int {
    (a + b) * 2
}

} // verus!

fn main() {
    assert_eq!(add(3, 4), 14);
    assert_eq!(add(5, 0), 10);
}
