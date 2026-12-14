constant MAX_RETRIES = 3;

sub totalAttempts(Int $extra --> Int) {
    MAX_RETRIES + $extra
}

say totalAttempts(2);
