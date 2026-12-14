#![feature(abi_x86_interrupt)]
use std::sync::atomic::{AtomicU32, Ordering};

static TICK_COUNT: AtomicU32 = AtomicU32::new(0);

#[repr(C)]
pub struct InterruptStackFrame {
    pub instruction_pointer: u64,
    pub code_segment: u64,
    pub cpu_flags: u64,
}

pub extern "x86-interrupt" fn timer_interrupt_handler(_frame: InterruptStackFrame) {
    TICK_COUNT.fetch_add(1, Ordering::Relaxed);
}
