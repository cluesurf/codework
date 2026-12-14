// Compile as a proc-macro crate; Kani verifies the post-expansion Rust code.
extern crate proc_macro;
use proc_macro::{TokenStream, TokenTree};

#[proc_macro_attribute]
pub fn double_result(_attribute: TokenStream, item: TokenStream) -> TokenStream {
    let mut tokens: Vec<TokenTree> = item.into_iter().collect();
    if let Some(TokenTree::Group(body)) = tokens.pop() {
        let wrapped: TokenStream = format!("{{ ({{ {} }}) * 2 }}", body.stream())
            .parse()
            .expect("valid wrapped function body");
        tokens.extend(wrapped);
    }
    tokens.into_iter().collect()
}

// Usage:
// #[double_result]
// fn add(a: i32, b: i32) -> i32 { a + b }
// add(3, 4) -> 14, add(5, 0) -> 10
