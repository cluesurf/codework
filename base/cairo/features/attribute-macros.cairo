// Defined in a Scarb `cairo-plugin` crate via `#[attribute_macro]` from `cairo_lang_macro`,
// which wraps the annotated function body to multiply its return value by 2 at compile time.
#[double_result]
fn add(left: i32, right: i32) -> i32 {
    left + right
}

fn main() {
    assert_eq!(add(3, 4), 14);
    assert_eq!(add(5, 0), 10);
}
