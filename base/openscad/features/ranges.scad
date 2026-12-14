// Stepped numeric range [start : step : end] summed over 2, 4, 6, 8, 10
stepped = [for (n = [2 : 2 : 10]) n];

function sum_vec(v, i = 0) =
  i >= len(v) ? 0 : v[i] + sum_vec(v, i + 1);

echo(stepped, sum_vec(stepped)); // ECHO: [2, 4, 6, 8, 10], 30
