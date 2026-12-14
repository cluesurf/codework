use vstd::prelude::*;

verus! {

pub fn inspect_primes() -> (summary: (usize, i32, i32))
    ensures
        summary == (5usize, 2i32, 11i32),
{
    let primes: [i32; 5] = [2, 3, 5, 7, 11];
    (primes.len(), primes[0], primes[primes.len() - 1])
}

} // verus!

fn main() {
    assert_eq!(inspect_primes(), (5, 2, 11));
}
