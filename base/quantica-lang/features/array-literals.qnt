fn inspect_primes() -> (int, int, int) {
    let primes = [2, 3, 5, 7, 11];
    let count = primes.len();
    return (count, primes[0], primes[count - 1]);
}

fn main() {
    print(inspect_primes());
}
