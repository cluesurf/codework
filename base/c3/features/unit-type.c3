module unit_type;

import std::io;

struct Unit {}

const Unit UNIT = {};

fn bool Unit.equals(self, Unit other) @operator(==) => true;

fn Unit record_ping()
{
	return UNIT;
}

fn bool verify_unit()
{
	Unit done = record_ping();
	return done == UNIT;
}

fn void main()
{
	io::printfn("%s size=%d", verify_unit() ? "true" : "false", Unit::size);
}
