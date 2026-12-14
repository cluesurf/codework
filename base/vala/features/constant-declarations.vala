const int MAX_RETRIES = 3;

int total_attempts (int extra) {
    return MAX_RETRIES + extra;
}

void main () {
    print ("%d\n", total_attempts (2));
}
