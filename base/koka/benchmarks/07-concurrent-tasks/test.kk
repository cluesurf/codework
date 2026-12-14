import std/os/env
import std/os/path
import std/os/file
import code

fun parse-nat-or(s : string, fallback : int) : int
  match parse-int(s.trim)
    Just(n) -> if n >= 1 then n else fallback
    Nothing -> fallback

pub fun main()
  val args = get-args()
  val (base-url, jobs-path, conc) = match args
    Cons(u, Cons(p, Cons(c, _))) -> (u, p, parse-nat-or(c, 4))
    Cons(u, Cons(p, Nil)) -> (u, p, 4)
    _ -> throw("Usage: program <base_url> <jobs_file> <concurrency>")

  val jobs-text = read-text-file(jobs-path.path)
  val sorted = run-jobs(base-url, jobs-text, conc)

  var completed := 0
  var failed := 0
  var checksum := 0

  sorted.foreach fn(r)
    match r.outcome
      JOk(v) ->
        completed := completed + 1
        checksum := checksum + v
        println(r.job-id ++ " ok " ++ v.show)
      JHttpError(c) ->
        failed := failed + 1
        println(r.job-id ++ " http_error " ++ c.show)
      JTimeout ->
        failed := failed + 1
        println(r.job-id ++ " timeout")

  println("completed " ++ completed.show ++ " failed " ++ failed.show ++ " checksum " ++ checksum.show)
