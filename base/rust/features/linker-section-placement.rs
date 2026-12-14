#[cfg_attr(target_os = "macos", unsafe(link_section = "__DATA,boot_header"))]
#[cfg_attr(not(target_os = "macos"), unsafe(link_section = ".boot_header"))]
#[used]
static BOOT_MAGIC: u32 = 0xCAFE_BABE;

fn main() {
    println!("0x{:X}", BOOT_MAGIC);
}
