// Build standalone native binary: cyna build hello.cy -o hello && ./hello
extern {
    c("puts") fn puts(text: c_str): c_int;
}

fn main(): i32 {
    const written: c_int = puts("Hello, Ada!");
    return if written >= 0 { 0 } else { 1 };
}
