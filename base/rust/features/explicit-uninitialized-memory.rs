use std::mem::MaybeUninit;

fn main() {
    let mut scratch: [MaybeUninit<u8>; 4] = [const { MaybeUninit::uninit() }; 4];
    for (i, slot) in scratch.iter_mut().enumerate() {
        slot.write((i + 1) as u8);
    }
    let initialized: [u8; 4] = scratch.map(|slot| unsafe { slot.assume_init() });
    let sum: u32 = initialized.iter().map(|&b| b as u32).sum();
    println!("{sum}");
}
