// Self-referential struct representing an inductive integer list
struct IntList {
  1: optional i32 head,
  2: optional IntList tail,
}

service ListService {
  i64 sumList(1: required IntList values),
}
