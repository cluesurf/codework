use fmt;

export fn find(grid: [][]int, target: int) (int, int) = {
	let position = (-1, -1);
	:outer for (let row = 0z; row < len(grid); row += 1) {
		for (let col = 0z; col < len(grid[row]); col += 1) {
			if (grid[row][col] == target) {
				position = (row: int, col: int);
				break :outer;
			};
		};
	};
	return position;
};

export fn main() void = {
	let first_row: [3]int = [1, 2, 3];
	let second_row: [3]int = [4, 5, 6];
	let grid: [2][]int = [first_row[..], second_row[..]];
	const hit = find(grid[..], 5);
	const miss = find(grid[..], 9);
	assert(hit.0 == 1 && hit.1 == 1 && miss.0 == -1 && miss.1 == -1);
	fmt::printfln("({}, {}) ({}, {})", hit.0, hit.1, miss.0, miss.1)!;
};
