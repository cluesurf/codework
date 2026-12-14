module deferred_statements;

import std::io;
import std::collections::list;

fn void run_with_trace(List{String}* trace)
{
	trace.push("open");
	defer trace.push("close");
	trace.push("work");
}

fn void main()
{
	List{String} trace;
	trace.init(mem);
	defer trace.free();
	run_with_trace(&trace);
	io::printfn("[%s, %s, %s]", trace[0], trace[1], trace[2]);
}
