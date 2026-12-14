% Instance data and output harness for 3-coloring the triangular prism graph
include "code.mzn";

vertex_count = 6;
color_count = 3;
edge_count = 9;
edges = [| 1, 2
         | 1, 3
         | 2, 3
         | 2, 4
         | 3, 5
         | 4, 5
         | 4, 6
         | 5, 6
         | 1, 6 |];

output [
  "coloring=", show(vertex_color), "\n"
];
