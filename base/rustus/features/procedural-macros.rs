use proc_macro::TokenStream;

#[proc_macro_derive(MakeGetters)]
pub fn make_getters(input: TokenStream) -> TokenStream {
    let item: syn::DeriveInput = syn::parse(input).unwrap();
    let name = &item.ident;
    let fields = match item.data {
        syn::Data::Struct(s) => s.fields,
        _ => panic!("MakeGetters requires a struct"),
    };
    let methods = fields.iter().map(|f| {
        let field = f.ident.as_ref().unwrap();
        let getter = quote::format_ident!("get_{}", field);
        let ty = &f.ty;
        quote::quote!(pub fn #getter(&self) -> &#ty { &self.#field })
    });
    quote::quote!(impl #name { #(#methods)* }).into()
}
