// Iterate directly over vector elements without manual index arithmetic
words = ["ant", "bear", "cat"];
lengths = [for (word = words) len(word)];

function sum_vec(v, i = 0) =
  i >= len(v) ? 0 : v[i] + sum_vec(v, i + 1);

echo(sum_vec(lengths)); // ECHO: 10
