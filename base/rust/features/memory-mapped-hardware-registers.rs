use std::ptr::{read_volatile, write_volatile};

#[repr(transparent)]
struct UartControl(u32);

impl UartControl {
    fn encode(enable: u32, baud_divider: u32) -> Self {
        Self((enable & 1) | ((baud_divider & 0x7F) << 1))
    }
}

fn configure_uart(reg: *mut u32) -> u32 {
    let value = UartControl::encode(1, 12);
    unsafe {
        write_volatile(reg, value.0);
        read_volatile(reg)
    }
}

fn main() {
    let mut mmio_word: u32 = 0;
    println!("0x{:X}", configure_uart(&mut mmio_word));
}
