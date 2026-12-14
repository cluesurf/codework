import std/os/env

type tree
  Leaf
  Node(left : tree, right : tree)

fun make-tree(depth : int) : div tree
  if depth <= 0 then Leaf
  else Node(make-tree(depth - 1), make-tree(depth - 1))

fun check-tree(t : tree) : int
  match t
    Leaf -> 1
    Node(l, r) -> 1 + check-tree(l) + check-tree(r)

fun pow2(n : int) : int
  var acc := 1
  for(1, n) fn(_)
    acc := acc * 2
  acc

fun parse-int-or(s : string, fallback : int) : int
  match parse-int(s.trim)
    Just(n) -> n
    Nothing -> fallback

pub fun main()
  val requested = match get-args()
    Cons(s, _) -> parse-int-or(s, 14)
    Nil -> 14

  val min-depth = 4
  val effective-max = if requested > min-depth + 2 then requested else min-depth + 2
  val stretch-depth = effective-max + 1

  val stretch-check = check-tree(make-tree(stretch-depth))
  println("stretch tree of depth " ++ stretch-depth.show ++ "\t check: " ++ stretch-check.show)

  val long-lived = make-tree(effective-max)

  var depth := min-depth
  while { depth <= effective-max }
    val iterations = pow2(effective-max - depth + min-depth)
    var total := 0
    for(1, iterations) fn(_)
      total := total + check-tree(make-tree(depth))
    println(iterations.show ++ "\t trees of depth " ++ depth.show ++ "\t check: " ++ total.show)
    depth := depth + 2

  println("long lived tree of depth " ++ effective-max.show ++ "\t check: " ++ check-tree(long-lived).show)
