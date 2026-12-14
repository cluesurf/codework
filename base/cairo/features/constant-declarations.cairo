const MAX_RETRIES: u32 = 3;

fn total_attempts(extra: u32) -> u32 {
    MAX_RETRIES + extra
}

fn main() {
    assert_eq!(total_attempts(2), 5);
}
