module atomic_memory_ordering;

import std::io;
import std::atomic;
import std::thread;

struct Channel
{
	int payload;
	Atomic{bool} ready;
}

fn int producer_run(void* raw)
{
	Channel* channel = (Channel*)raw;
	channel.payload = 42;
	channel.ready.store(true, RELEASE);
	return 0;
}

fn void main()
{
	Channel channel;
	Thread producer;
	producer.create(&producer_run, &channel)!!;
	while (!channel.ready.load(ACQUIRE)) {}
	int observed = channel.payload;
	producer.join()!!;
	io::printfn("payload=%d", observed);
}
