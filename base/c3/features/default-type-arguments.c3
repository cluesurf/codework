module container <Type>;

struct Container
{
	Type value;
}

module default_type_arguments;

import std::io;
import container;

alias DefaultContainer = Container{String};

macro make_container(value, $Type = String)
{
	return (Container{$Type}){ .value = value };
}

fn void main()
{
	DefaultContainer ready = make_container("ready");
	Container{int} answer = make_container(42, int);
	io::printfn("%s %d", ready.value, answer.value);
}
