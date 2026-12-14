#[cfg(target_arch = "aarch64")]
fn add_four_f32(a: [f32; 4], b: [f32; 4]) -> [f32; 4] {
    use std::arch::aarch64::{vaddq_f32, vld1q_f32, vst1q_f32};
    let mut out = [0.0_f32; 4];
    unsafe { vst1q_f32(out.as_mut_ptr(), vaddq_f32(vld1q_f32(a.as_ptr()), vld1q_f32(b.as_ptr()))); }
    out
}

#[cfg(target_arch = "x86_64")]
fn add_four_f32(a: [f32; 4], b: [f32; 4]) -> [f32; 4] {
    use std::arch::x86_64::{_mm_add_ps, _mm_loadu_ps, _mm_storeu_ps};
    let mut out = [0.0_f32; 4];
    unsafe { _mm_storeu_ps(out.as_mut_ptr(), _mm_add_ps(_mm_loadu_ps(a.as_ptr()), _mm_loadu_ps(b.as_ptr()))); }
    out
}

fn main() {
    println!("{:?}", add_four_f32([1.0, 2.0, 3.0, 4.0], [10.0, 20.0, 30.0, 40.0]));
}
