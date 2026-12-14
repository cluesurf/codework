extern crate proc_macro;
use proc_macro::{Delimiter, TokenStream, TokenTree};

#[proc_macro_derive(MakeGetters)]
pub fn make_getters(input: TokenStream) -> TokenStream {
    let tokens: Vec<TokenTree> = input.into_iter().collect();
    let struct_name = tokens.get(1).map(|t| t.to_string()).unwrap_or_default();
    let mut methods = String::new();
    if let Some(TokenTree::Group(body)) = tokens.last() {
        if body.delimiter() == Delimiter::Brace {
            let fields: Vec<String> = body.stream().into_iter().map(|t| t.to_string()).collect();
            for chunk in fields.split(|token| token == ",") {
                if chunk.len() >= 3 && chunk[1] == ":" {
                    let (field, ty) = (&chunk[0], &chunk[2]);
                    methods.push_str(&format!("pub fn get_{field}(&self) -> {ty} {{ self.{field} }}"));
                }
            }
        }
    }
    format!("impl {struct_name} {{ {methods} }}").parse().unwrap()
}
