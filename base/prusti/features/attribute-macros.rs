// In a proc-macro crate, `#[proc_macro_attribute] pub fn double_result`
// rewrites the annotated function AST to multiply its return value by 2.

macro_rules! double_result {
    (fn $name:ident($($arg:ident: $ty:ty),*) -> $ret:ty $body:block) => {
        fn $name($($arg: $ty),*) -> $ret {
            let value: $ret = $body;
            value * 2
        }
    };
}

double_result! {
    fn add(a: i32, b: i32) -> i32 {
        a + b
    }
}

fn main() {
    assert_eq!(add(3, 4), 14);
    assert_eq!(add(5, 0), 10);
}
