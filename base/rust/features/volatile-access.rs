use std::ptr::{read_volatile, write_volatile};

fn pulse_status_register(status_register: *mut u32) -> (u32, u32) {
    unsafe {
        write_volatile(status_register, 0x1);
        write_volatile(status_register, 0x2);
        let first_read = read_volatile(status_register);
        let second_read = read_volatile(status_register);
        (first_read, second_read)
    }
}

fn main() {
    let mut register_word: u32 = 0;
    let (first, second) = pulse_status_register(&mut register_word);
    assert_eq!((first, second), (0x2, 0x2));
    println!("0x{first:X} 0x{second:X}");
}
