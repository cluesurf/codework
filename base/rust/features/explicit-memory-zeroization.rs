use std::ptr::write_volatile;
use std::sync::atomic::{Ordering, compiler_fence};

fn explicit_zeroize(buf: &mut [u8]) {
    for byte in buf.iter_mut() {
        unsafe { write_volatile(byte, 0); }
    }
    compiler_fence(Ordering::SeqCst);
}

fn main() {
    let mut key_buf = [0_u8; 32];
    for (i, slot) in key_buf.iter_mut().enumerate() {
        *slot = (i + 1) as u8;
    }
    let tag: u8 = key_buf.iter().fold(0, |acc, &b| acc ^ b);
    explicit_zeroize(&mut key_buf);
    println!("tag={tag} wiped={}", key_buf.iter().all(|&b| b == 0));
}
