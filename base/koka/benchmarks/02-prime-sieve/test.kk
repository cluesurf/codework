import std/os/env
import code

fun parse-nat-or(s : string, fallback : int) : int
  match parse-int(s.trim)
    Just(n) -> if n >= 0 then n else fallback
    Nothing -> fallback

pub fun main()
  val limit = match get-args()
    Cons(s, _) -> parse-nat-or(s, 1000000)
    Nil -> 1000000

  val (count, last-prime, total-sum) = sieve(limit)
  println(count.show ++ " " ++ last-prime.show ++ " " ++ total-sum.show)
