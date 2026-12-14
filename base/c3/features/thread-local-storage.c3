module thread_local_storage;

import std::io;
import std::thread;

tlocal int counter = 0;

struct WorkerArg
{
	int increments;
	int result;
}

fn int worker_run(void* raw)
{
	WorkerArg* work = (WorkerArg*)raw;
	for (int i = 0; i < work.increments; i++)
	{
		counter++;
	}
	work.result = counter;
	return 0;
}

fn void main()
{
	WorkerArg task_a = { 3, 0 };
	WorkerArg task_b = { 7, 0 };
	Thread thread_a;
	Thread thread_b;
	thread_a.create(&worker_run, &task_a)!!;
	thread_b.create(&worker_run, &task_b)!!;
	thread_a.join()!!;
	thread_b.join()!!;
	io::printfn("a=%d b=%d main=%d", task_a.result, task_b.result, counter);
}
