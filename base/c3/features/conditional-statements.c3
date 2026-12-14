module conditional_statements;

import std::io;
import std::collections::list;

fn void record_sign(int n, List{String}* log)
{
	if (n > 0)
	{
		log.push("pos");
	}
	else if (n == 0)
	{
		log.push("zero");
	}
	else
	{
		log.push("neg");
	}
}

fn void main()
{
	List{String} log;
	log.init(mem);
	defer log.free();
	record_sign(4, &log);
	record_sign(0, &log);
	record_sign(-9, &log);
	io::printfn("%s %s %s", log[0], log[1], log[2]);
}
