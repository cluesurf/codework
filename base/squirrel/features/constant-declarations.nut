const MAX_RETRIES = 3;

function totalAttempts(extra) {
    return MAX_RETRIES + extra;
}

print(totalAttempts(2) + "\n");
