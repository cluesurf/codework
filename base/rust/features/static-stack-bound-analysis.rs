// Report per-function stack frames: RUSTFLAGS="-Z emit-stack-sizes" cargo +nightly build --release
#[inline(never)]
fn filter_sample(raw: u32) -> u32 {
    let mut scratch = [0_u8; 32];
    for (i, slot) in scratch.iter_mut().enumerate() {
        *slot = raw.wrapping_add(i as u32) as u8;
    }
    scratch.iter().map(|&b| b as u32).sum()
}

#[inline(never)]
pub fn sensor_step(seed: u32) -> u32 {
    let mut window = [0_u8; 64];
    for (i, slot) in window.iter_mut().enumerate() {
        *slot = (seed ^ i as u32) as u8;
    }
    filter_sample(window.iter().map(|&b| b as u32).sum())
}

fn main() {
    println!("{}", sensor_step(7));
}
