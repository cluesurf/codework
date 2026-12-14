type
  FixedVec[T; N: static[int]] = object
    data: array[N, T]

proc len[T; N: static[int]](v: FixedVec[T, N]): int =
  N

proc head[T; N: static[int]](v: FixedVec[T, N]): T =
  static: doAssert N > 0, "FixedVec must be non-empty"
  v.data[0]

let vec = FixedVec[int, 3](data: [1, 2, 3])
echo vec.len(), " ", vec.head()
