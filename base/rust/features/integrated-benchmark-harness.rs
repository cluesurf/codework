// Run integrated microbenchmarks: cargo +nightly bench
#![feature(test)]
extern crate test;

use std::hint::black_box;
use test::Bencher;

#[bench]
fn benchmark_sum_100(b: &mut Bencher) {
    b.iter(|| (1..=black_box(100_u64)).sum::<u64>());
}
