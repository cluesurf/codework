const MAX_RETRIES: i32 = 3;

fn total_attempts(extra: i32): i32 {
    return MAX_RETRIES + extra;
}

fn main(): i32 {
    return if total_attempts(2) == 5 { 0 } else { 1 };
}
