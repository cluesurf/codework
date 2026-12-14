use std::hint::black_box;

const FE_DOWNWARD: i32 = 0x0400;
const FE_UPWARD: i32 = 0x0800;
const FE_TONEAREST: i32 = 0x0000;

unsafe extern "C" {
    fn fesetround(mode: i32) -> i32;
}

fn main() {
    let down = unsafe {
        fesetround(FE_DOWNWARD);
        black_box(1.0_f64) / black_box(3.0_f64)
    };
    let up = unsafe {
        fesetround(FE_UPWARD);
        let val = black_box(1.0_f64) / black_box(3.0_f64);
        fesetround(FE_TONEAREST);
        val
    };
    println!("up>down={} ulp_diff={:e}", up > down, up - down);
}
