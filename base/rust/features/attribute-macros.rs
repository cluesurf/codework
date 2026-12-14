// Defined in a proc-macro crate:
// #[proc_macro_attribute]
// pub fn double_result(_attr: TokenStream, item: TokenStream) -> TokenStream { ... }

macro_rules! double_result {
    (fn $name:ident($($arg:ident: $ty:ty),*) -> $ret:ty $body:block) => {
        fn $name($($arg: $ty),*) -> $ret {
            let result: $ret = $body;
            result * 2
        }
    };
}

double_result! {
    fn add(a: i32, b: i32) -> i32 {
        a + b
    }
}

fn main() {
    println!("{} {}", add(3, 4), add(5, 0));
}
