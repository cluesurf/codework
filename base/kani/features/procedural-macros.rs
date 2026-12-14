extern crate proc_macro;
use proc_macro::{Delimiter, TokenStream, TokenTree};

#[proc_macro_derive(MakeGetters)]
pub fn make_getters(input: TokenStream) -> TokenStream {
    let tokens: Vec<TokenTree> = input.into_iter().collect();
    let struct_index = tokens.iter().position(|token| token.to_string() == "struct").unwrap();
    let struct_name = tokens[struct_index + 1].to_string();
    let mut methods = String::new();
    if let Some(TokenTree::Group(fields)) = tokens.iter().find(|t| {
        matches!(t, TokenTree::Group(group) if group.delimiter() == Delimiter::Brace)
    }) {
        let field_tokens: Vec<TokenTree> = fields.stream().into_iter().collect();
        for chunk in field_tokens.split(|t| t.to_string() == ",") {
            if let [TokenTree::Ident(field), _, rest @ ..] = chunk {
                let field_type: String = rest.iter().map(ToString::to_string).collect();
                methods.push_str(&format!(
                    "pub fn get_{field}(&self) -> {field_type} {{ self.{field} }}"
                ));
            }
        }
    }
    format!("impl {struct_name} {{ {methods} }}").parse().unwrap()
}
// Usage: #[derive(MakeGetters)] struct Point { x: i32, y: i32 } -> Point { x: 3, y: 8 }.get_y() == 8
