// Flix provides JVM fixed-width signed integers: Int8 (1B), Int16 (2B), Int32 (4B), Int64 (8B).
def main(): Unit \ IO =
    let small: Int8 = 127i8;
    let shortMax: Int16 = 32767i16;
    let port: Int32 = 65535;
    let counter: Int64 = 1_000_000_000_000i64;
    println((small, Int8.size() / 8, Int8.maxValue()));
    println((shortMax, Int16.size() / 8, Int16.maxValue()));
    println((port, Int32.size() / 8));
    println((counter, Int64.size() / 8))
