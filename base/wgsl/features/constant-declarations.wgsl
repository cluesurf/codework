const MAX_RETRIES: u32 = 3u;

fn totalAttempts(extra: u32) -> u32 {
    return MAX_RETRIES + extra;
}

fn runExample() -> u32 {
    return totalAttempts(2u);
}
