fn take_int32(value: i32) -> i32 { value }
fn take_uint64(value: u64) -> u64 { value }
fn take_float32(value: f32) -> f32 { value }
fn take_float64(value: f64) -> f64 { value }

fn main() {
    // Unsuffixed numeric literals infer their concrete type from each target parameter.
    // Rust separates integer and float literal families rather than coercing ints to floats.
    let int_limit = 10;
    let float_limit = 10.0;
    let as_int32 = take_int32(int_limit);
    let as_uint64 = take_uint64(10);
    let as_float32 = take_float32(10.0);
    let as_float64 = take_float64(float_limit);
    assert_eq!((as_int32, as_uint64), (10, 10));
    assert_eq!((as_float32, as_float64), (10.0, 10.0));
    println!("{as_int32} {as_uint64} {as_float32:.1} {as_float64:.1}");
}
