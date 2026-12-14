module type_directed_dot_shorthand;

import std::io;

enum Status
{
	PENDING,
	READY,
	DONE,
}

fn String describe(Status status)
{
	switch (status)
	{
		case PENDING: return "pending";
		case READY: return "ready";
		case DONE: return "done";
	}
}

fn void main()
{
	// Expected type Status lets the call omit the Status prefix.
	io::printn(describe(READY));
}
