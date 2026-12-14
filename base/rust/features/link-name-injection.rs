unsafe extern "C" {
    #[link_name = "platform_monotonic_nanos"]
    fn wall_clock_nano() -> i64;
}

pub fn read_monotonic_nanos() -> i64 {
    let timestamp = unsafe { wall_clock_nano() };
    assert!(timestamp > 0);
    timestamp
}
