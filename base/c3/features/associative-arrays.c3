module associative_arrays;

import std::io;
import std::collections::map;

fn int lookup_updated_score(String name)
{
	HashMap{String, int} scores;
	scores.init(mem);
	defer scores.free();

	scores.set("ada", 95);
	scores.set("lin", 88);
	scores.set("sam", 91);
	scores.set("lin", 92);
	return scores.get(name) ?? 0;
}

fn void main()
{
	io::printfn("lin=%d ada=%d",
		lookup_updated_score("lin"),
		lookup_updated_score("ada"));
}
