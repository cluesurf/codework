import std/os/env

fun parse-nat-or(s : string, fallback : int) : int
  match parse-int(s.trim)
    Just(n) -> if n >= 0 then n else fallback
    Nothing -> fallback

pub fun main()
  val limit = match get-args()
    Cons(s, _) -> parse-nat-or(s, 1000000)
    Nil -> 1000000

  if limit < 2 then
    println("0 0 0")
    return ()

  var is-prime := vector(limit + 1, True)
  is-prime[0] := False
  is-prime[1] := False

  var p := 2
  while { p * p <= limit }
    if is-prime[p] then
      var m := p * p
      while { m <= limit }
        is-prime[m] := False
        m := m + p
    p := p + 1

  var count := 0
  var last-prime := 0
  var total-sum := 0
  for(2, limit) fn(i)
    if is-prime[i] then
      count := count + 1
      last-prime := i
      total-sum := total-sum + i

  println(count.show ++ " " ++ last-prime.show ++ " " ++ total-sum.show)
