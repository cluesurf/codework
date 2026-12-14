// Invoke built-in benchmark runner with: manitc bench
#[bench]
fn benchmark_sum_100(b: &mut Bench) {
    b.iter(|| {
        let mut total = 0;
        let mut i = 1;
        while i <= 100 {
            total = total + i;
            i = i + 1;
        }
        return total;
    });
}
