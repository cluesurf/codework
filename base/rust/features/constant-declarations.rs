const MAX_RETRIES: u32 = 3;

fn total_attempts(extra: u32) -> u32 {
    MAX_RETRIES + extra
}

fn main() {
    println!("{}", total_attempts(2));
}
