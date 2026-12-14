import std/os/env
import std/os/path
import std/os/file

fun parse-nat-or(s : string, fallback : int) : int
  match parse-int(s.trim)
    Just(n) -> if n >= 0 then n else fallback
    Nothing -> fallback

fun hash-str(s : string, mod-n : int) : int
  var h := 0
  s.list.foreach fn(c)
    h := (h * 131 + c.int) % mod-n
  h

fun update-bucket(xs : list<(string, int)>, key : string) : (list<(string, int)>, bool)
  match xs
    Nil -> (Cons((key, 1), Nil), True)
    Cons((k, v), rest) ->
      if k == key then (Cons((k, v + 1), rest), False)
      else
        val (next-rest, inserted) = update-bucket(rest, key)
        (Cons((k, v), next-rest), inserted)

fun before-entry(a : (string, int), b : (string, int)) : bool
  val (wa, ca) = a
  val (wb, cb) = b
  if ca != cb then ca > cb
  else wa < wb

fun merge-entries(xs : list<(string, int)>, ys : list<(string, int)>) : div list<(string, int)>
  match (xs, ys)
    (Nil, _) -> ys
    (_, Nil) -> xs
    (Cons(x, xrest), Cons(y, yrest)) ->
      if before-entry(x, y) then Cons(x, merge-entries(xrest, ys))
      else Cons(y, merge-entries(xs, yrest))

fun split-list(xs : list<(string, int)>, a : list<(string, int)>, b : list<(string, int)>) : (list<(string, int)>, list<(string, int)>)
  match xs
    Nil -> (a, b)
    Cons(x, Nil) -> (Cons(x, a), b)
    Cons(x, Cons(y, rest)) -> split-list(rest, Cons(x, a), Cons(y, b))

fun sort-entries(xs : list<(string, int)>) : div list<(string, int)>
  match xs
    Nil -> Nil
    Cons(_, Nil) -> xs
    _ ->
      val (left, right) = split-list(xs, Nil, Nil)
      merge-entries(sort-entries(left), sort-entries(right))

pub fun main()
  val args = get-args()
  val (file-path, top-n) = match args
    Cons(p, Cons(t, _)) -> (p, parse-nat-or(t, 10))
    Cons(p, Nil) -> (p, 10)
    Nil -> throw("Usage: program <input_file> [top_n]")

  val content = read-text-file(file-path.path)
  val bucket-count = 16384
  var buckets := vector(bucket-count, Nil)
  var total-words := 0
  var unique-words := 0
  var word-rev : list<char> := Nil

  fun flush-word()
    match word-rev
      Nil -> ()
      _ ->
        val w = word-rev.reverse.string
        word-rev := Nil
        val h = hash-str(w, bucket-count)
        val (next-b, inserted) = update-bucket(buckets[h], w)
        buckets[h] := next-b
        total-words := total-words + 1
        if inserted then unique-words := unique-words + 1

  content.list.foreach fn(c)
    if c >= 'A' && c <= 'Z' then
      val lower = char(c.int + 32)
      word-rev := Cons(lower, word-rev)
    else if c >= 'a' && c <= 'z' then
      word-rev := Cons(c, word-rev)
    else
      flush-word()

  flush-word()

  var all-entries : list<(string, int)> := Nil
  for(0, bucket-count - 1) fn(i)
    buckets[i].foreach fn(entry)
      all-entries := Cons(entry, all-entries)

  val sorted = sort-entries(all-entries)
  var remaining := if top-n < unique-words then top-n else unique-words
  var cur := sorted
  while { remaining > 0 }
    match cur
      Nil -> remaining := 0
      Cons((w, c), rest) ->
        println(w ++ " " ++ c.show)
        cur := rest
        remaining := remaining - 1

  println("total " ++ total-words.show ++ " unique " ++ unique-words.show)
