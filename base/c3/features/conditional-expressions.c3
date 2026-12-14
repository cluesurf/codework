module conditional_expressions;

import std::io;

fn String classify(int temperature)
{
	String tier = temperature >= 30 ? "hot" : (temperature >= 15 ? "mild" : "cold");
	return tier;
}

fn void main()
{
	io::printfn("%s %s %s", classify(32), classify(20), classify(5));
}
