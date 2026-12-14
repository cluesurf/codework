// Adapted from the Cyna README Start Here example
extern {
    c("puts") fn puts(text: c_str): c_int;
}

fn main(): i32 {
    const written = puts("Hello, world!");
    return 0;
}
