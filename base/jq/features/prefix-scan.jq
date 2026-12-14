def prefixSum:
  [foreach .[] as $item (0; . + $item)];

[3, 1, 4, 1, 5] | prefixSum
