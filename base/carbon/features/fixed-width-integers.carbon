library "fixed_width_integers";
import Cpp inline """
#include <cstddef>
#include <cstdint>
size_t SizeI8() { return sizeof(int8_t); }
size_t SizeU16() { return sizeof(uint16_t); }
size_t SizeI64() { return sizeof(int64_t); }
""";

fn FixedWidthDemo() -> (i8, u16, i64, i64, i64, i64) {
  let small: i8 = 127;
  let port: u16 = 65535;
  let counter: i64 = 1_000_000_000_000;
  return (
    small,
    port,
    counter,
    Cpp.SizeI8() as i64,
    Cpp.SizeU16() as i64,
    Cpp.SizeI64() as i64,
  );
}
