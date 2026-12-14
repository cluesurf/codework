% Parameterized graph coloring model in MiniZinc
int: vertex_count;
int: color_count;
int: edge_count;
array[1..edge_count, 1..2] of int: edges;

array[1..vertex_count] of var 1..color_count: vertex_color;

constraint forall(edge_index in 1..edge_count)(
  vertex_color[edges[edge_index, 1]] != vertex_color[edges[edge_index, 2]]
);

constraint vertex_color[1] = 1;

solve satisfy;
