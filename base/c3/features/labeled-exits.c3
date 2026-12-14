module labeled_exits;

import std::io;

struct Coord
{
	int row;
	int col;
}

fn Coord find_in_grid(int[3][2]* grid, int target)
{
	Coord found = { -1, -1 };
	for OUTER: (usz row = 0; row < 2; row++)
	{
		for (usz col = 0; col < 3; col++)
		{
			if ((*grid)[row][col] == target)
			{
				found = { (int)row, (int)col };
				break OUTER;
			}
		}
	}
	return found;
}

fn void main()
{
	int[3][2] grid = { { 1, 2, 3 }, { 4, 5, 6 } };
	Coord hit = find_in_grid(&grid, 5);
	Coord miss = find_in_grid(&grid, 9);
	io::printfn("(%d, %d) (%d, %d)", hit.row, hit.col, miss.row, miss.col);
}
