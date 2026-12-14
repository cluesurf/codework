// Thrift allows omitting optional field and method terminators
struct PairInput {
  1: required i32 a
  2: required i32 b
}

struct PairResult {
  1: required i32 left
  2: required i32 right
  3: required i32 sum
}

service PairService {
  PairResult sumPair(1: required i32 a, 2: required i32 b)
}
