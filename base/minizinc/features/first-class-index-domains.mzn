% Share named index-set values across multiple 2D arrays so resizing stays in sync.
int: grid_size = 3;
set of int: rows = 1..grid_size;
set of int: cols = 1..grid_size;

array[rows, cols] of int: grid_a =
  array2d(rows, cols, [r * 10 + c | r in rows, c in cols]);
array[rows, cols] of int: grid_b =
  array2d(rows, cols, [r + c | r in rows, c in cols]);

bool: aligned_domains =
  index_set_1(grid_a) == rows /\
  index_set_1(grid_b) == rows /\
  index_set_2(grid_a) == cols /\
  index_set_2(grid_b) == cols;

int: grid_cells = card(rows) * card(cols);
constraint assert(aligned_domains /\ grid_cells == 9, "shared 2D index domain mismatch");

solve satisfy;
output [
  "grid_cells = ", show(grid_cells), "\n",
  "aligned_domains = ", show(aligned_domains), "\n"
];
