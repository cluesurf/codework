// Registered as a Scarb `cairo-plugin` via `#[derive_macro]` in `cairo_lang_macro`.
// At compile time it parses `Point`'s fields and emits `get_x` and `get_y` trait methods.
#[derive(Copy, Drop, MakeGetters)]
struct Point {
    x: i32,
    y: i32,
}

fn main() {
    let point = Point { x: 3, y: 8 };
    assert_eq!(point.get_x(), 3);
    assert_eq!(point.get_y(), 8);
}
