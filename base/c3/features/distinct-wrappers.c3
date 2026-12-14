module distinct_wrappers;

import std::io;

typedef Celsius = double;
typedef Fahrenheit = double;

fn bool is_boiling(Celsius temperature)
{
	return (double)temperature >= 100.0;
}

fn void main()
{
	Celsius boiling = (Celsius)100.0;
	Fahrenheit warm = (Fahrenheit)100.0;
	// Passing `warm` or a raw `double` variable to `is_boiling` fails to compile.
	io::printfn("%s (fahrenheit=%.1f)", is_boiling(boiling) ? "true" : "false", (double)warm);
}
