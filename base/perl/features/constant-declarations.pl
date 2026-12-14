use v5.40;
use constant MAX_RETRIES => 3;

sub total_attempts($extra) {
    return MAX_RETRIES + $extra;
}

say total_attempts(2);
