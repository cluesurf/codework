use std::arch::asm;

fn add_asm(a: u64, b: u64) -> u64 {
    let mut out = a;
    unsafe {
        #[cfg(target_arch = "aarch64")]
        asm!("add {0}, {0}, {1}", inout(reg) out, in(reg) b, options(pure, nomem, nostack));
        #[cfg(target_arch = "x86_64")]
        asm!("add {0}, {1}", inout(reg) out, in(reg) b, options(pure, nomem, nostack));
    }
    out
}

fn main() {
    println!("{}", add_asm(19, 23));
}
