cube = reshape(1:12, [2, 3, 2]);
permuted = permute(cube, [2, 1, 3]);

printf("shape=[%d %d %d] match=%d\n", ...
  size(permuted), permuted(2, 1, 2) == cube(1, 2, 2));
