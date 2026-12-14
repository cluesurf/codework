const MAX_RETRIES: int = 3;

fn total_attempts(extra: int) -> int {
    return MAX_RETRIES + extra;
}

fn main() {
    print(total_attempts(2));
}
