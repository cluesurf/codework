// Procedural attribute macro rewriting an annotated function to double its return value.
use proc_macro::TokenStream;

#[proc_macro_attribute]
pub fn double_result(_attr: TokenStream, item: TokenStream) -> TokenStream {
    let func: syn::ItemFn = syn::parse(item).unwrap();
    let sig = &func.sig;
    let body = &func.block;
    quote::quote!(#sig { (#body) * 2 }).into()
}

// Usage:
// #[double_result]
// fn add(a: i64, b: i64) -> i64 { a + b } // add(3, 4) == 14
