import std/os/env
import std/os/path
import std/os/file
import code

fun parse-nat-or(s : string, fallback : int) : int
  match parse-int(s.trim)
    Just(n) -> if n >= 0 then n else fallback
    Nothing -> fallback

pub fun main()
  val args = get-args()
  val (file-path, top-n) = match args
    Cons(p, Cons(t, _)) -> (p, parse-nat-or(t, 10))
    Cons(p, Nil) -> (p, 10)
    Nil -> throw("Usage: program <input_file> [top_n]")

  val content = read-text-file(file-path.path)
  val (top, total-words, unique-words) = word-frequencies(content, top-n)
  top.foreach fn(entry)
    val (w, c) = entry
    println(w ++ " " ++ c.show)
  println("total " ++ total-words.show ++ " unique " ++ unique-words.show)
