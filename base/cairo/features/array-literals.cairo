fn inspect_primes() -> (usize, u32, u32) {
    let primes: [u32; 5] = [2, 3, 5, 7, 11];
    let view = primes.span();
    (view.len(), *view.at(0), *view.at(view.len() - 1))
}

fn main() {
    assert_eq!(inspect_primes(), (5, 2, 11));
}
