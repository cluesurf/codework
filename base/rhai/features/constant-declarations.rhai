const MAX_RETRIES = 3;

fn totalAttempts(extra) {
    MAX_RETRIES + extra
}

print(totalAttempts(2)); // 5
