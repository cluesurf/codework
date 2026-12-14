// Run benchmarks directly via: c3c benchmark integrated-benchmark-harness.c3
module integrated_benchmark_harness;

fn void benchmark_sum_100() @benchmark
{
	int total = 0;
	for (int i = 1; i <= 100; i++)
	{
		total += i;
	}
	assert(total == 5050);
}
