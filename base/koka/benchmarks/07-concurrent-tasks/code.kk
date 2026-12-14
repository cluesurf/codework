import std/num/int32

extern import
  c file "http-pool.c"

extern c-run-http-pool(base-url : string, jobs-text : string, concurrency : int32) : io string
  c "kk_run_http_pool"

pub type job-outcome
  JOk(value : int)
  JHttpError(status : int)
  JTimeout

pub struct job-result
  job-id : string
  outcome : job-outcome

fun merge-results(xs : list<job-result>, ys : list<job-result>) : div list<job-result>
  match (xs, ys)
    (Nil, _) -> ys
    (_, Nil) -> xs
    (Cons(x, xr), Cons(y, yr)) ->
      if x.job-id <= y.job-id then Cons(x, merge-results(xr, ys))
      else Cons(y, merge-results(xs, yr))

fun split-results(xs : list<job-result>, a : list<job-result>, b : list<job-result>) : (list<job-result>, list<job-result>)
  match xs
    Nil -> (a, b)
    Cons(x, Nil) -> (Cons(x, a), b)
    Cons(x, Cons(y, rest)) -> split-results(rest, Cons(x, a), Cons(y, b))

fun sort-results(xs : list<job-result>) : div list<job-result>
  match xs
    Nil -> Nil
    Cons(_, Nil) -> xs
    _ ->
      val (l, r) = split-results(xs, Nil, Nil)
      merge-results(sort-results(l), sort-results(r))

fun parse-result-line(line : string) : maybe<job-result>
  val parts = line.trim.split(" ")
  match parts
    Cons(jid, Cons("ok", Cons(vstr, _))) ->
      match parse-int(vstr)
        Just(v) -> Just(Job-result(jid, JOk(v)))
        Nothing -> Just(Job-result(jid, JTimeout))
    Cons(jid, Cons("http_error", Cons(cstr, _))) ->
      match parse-int(cstr)
        Just(c) -> Just(Job-result(jid, JHttpError(c)))
        Nothing -> Just(Job-result(jid, JTimeout))
    Cons(jid, Cons("timeout", _)) -> Just(Job-result(jid, JTimeout))
    _ -> Nothing

pub fun run-jobs(base-url : string, jobs-text : string, conc : int) : io list<job-result>
  val raw-out = c-run-http-pool(base-url, jobs-text, conc.int32)
  var results : list<job-result> := Nil
  raw-out.split("\n").foreach fn(line)
    val t = line.trim
    if !t.is-empty then
      match parse-result-line(t)
        Just(r) -> results := Cons(r, results)
        Nothing -> ()
  sort-results(results)
