module variable_assignment;

import std::io;

fn int update_score()
{
	int score = 10;
	score = score + 15;
	score = 40;
	return score;
}

fn void main()
{
	io::printfn("%d", update_score());
}
