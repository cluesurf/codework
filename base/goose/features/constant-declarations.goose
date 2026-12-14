const MAX_RETRIES: i32 = 3;

fn totalAttempts(extra: i32) -> i32 {
    return MAX_RETRIES + extra;
}

fn main() {
    print(totalAttempts(2)); // 5
}
