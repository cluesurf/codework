trait Printable<T> {
    fn render(self: @T) -> ByteArray;
}

impl I32Printable of Printable<i32> {
    fn render(self: @i32) -> ByteArray {
        format!("{}", *self)
    }
}

impl BoolPrintable of Printable<bool> {
    fn render(self: @bool) -> ByteArray {
        if *self { "true" } else { "false" }
    }
}

fn format_pair<A, B, +Printable<A>, +Printable<B>, +Drop<A>, +Drop<B>>(
    first: A,
    second: B,
) -> ByteArray {
    format!("{}, {}", first.render(), second.render())
}

fn main() {
    assert_eq!(format_pair(7_i32, true), "7, true");
}
