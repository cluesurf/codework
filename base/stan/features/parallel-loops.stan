// Data-parallel shard execution using Stan's built-in map_rect (Intel TBB / MPI).
functions {
  vector square_shard(vector phi, vector theta, data array[] real x_r, data array[] int x_i) {
    int n = size(x_r);
    vector[n] squared;
    for (i in 1:n) {
      squared[i] = x_r[i] ^ 2;
    }
    return squared;
  }
}

transformed data {
  vector[0] phi;
  array[2] vector[0] theta;
  array[2, 3] real shards = {{1.0, 2.0, 3.0}, {4.0, 5.0, 6.0}};
  array[2, 0] int empty_ints;
  vector[6] ys = map_rect(square_shard, phi, theta, shards, empty_ints); // [1, 4, 9, 16, 25, 36]
}
