struct Summary {
    length: i64,
    first: i32,
    last: i32,
}

fn inspectPrimes() -> Summary {
    let primes = [2, 3, 5, 7, 11];
    return Summary { primes.len, primes[0], primes[primes.len - 1] };
}

fn main() {
    let info = inspectPrimes();
    print(info.length, " ", info.first, " ", info.last); // 5 2 11
}
