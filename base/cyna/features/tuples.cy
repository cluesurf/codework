fn main(): i32 {
    const pioneer: (string, i32) = ("Ada", 1843);
    const name: string = pioneer.0;
    const year: i32 = pioneer.1;
    return if name == "Ada" && year == 1843 { 0 } else { 1 };
}
