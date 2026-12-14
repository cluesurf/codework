// Flix JVM numeric suffixes fix exact signed integer and float widths at the literal site.
def main(): Unit \ IO =
    let small = 127i8;
    let wide = 1000i64;
    let ratio = 0.5f32;
    println((small, Int8.size() / 8));
    println((wide, Int64.size() / 8));
    println((ratio, Float32.size() / 8))
