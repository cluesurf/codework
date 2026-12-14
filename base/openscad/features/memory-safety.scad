// Value-semantic immutable vectors prevent dangling references and data races without GC
nums = [1, 2, 3, 4];
slice = [for (i = [1 : 2]) nums[i]];

function sum_vec(v, i = 0) =
  i >= len(v) ? 0 : v[i] + sum_vec(v, i + 1);

// Derived vector appends safely after reading slice; no pointers or tracing GC
updated = concat(nums, [5]);
echo(sum_vec(slice), updated); // ECHO: 5, [1, 2, 3, 4, 5]
