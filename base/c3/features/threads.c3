module threads_demo;

import std::io;
import std::thread;

struct PartialSumTask
{
	int[] values;
	int total;
}

fn int sum_worker(void* raw)
{
	PartialSumTask* task = (PartialSumTask*)raw;
	int acc = 0;
	foreach (value : task.values) acc += value;
	task.total = acc;
	return 0;
}

fn int threaded_sum(int[] left, int[] right)
{
	PartialSumTask first = { .values = left, .total = 0 };
	PartialSumTask second = { .values = right, .total = 0 };
	Thread t1;
	Thread t2;
	t1.create(&sum_worker, &first)!!;
	t2.create(&sum_worker, &second)!!;
	t1.join()!!;
	t2.join()!!;
	return first.total + second.total;
}

fn void main()
{
	int[3] a = { 1, 2, 3 };
	int[3] b = { 4, 5, 6 };
	io::printfn("%d", threaded_sum(&a, &b));
}
