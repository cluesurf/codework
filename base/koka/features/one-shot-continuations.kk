effect ask-name
  ctl ask-name() : string

fun greet-user() : ask-name string
  "Hello " ++ ask-name()

pub fun handle-ask-name(action : () -> <ask-name|e> a) : <exn|e> a
  var resumed := False
  with handler
    ctl ask-name()
      if resumed then throw("continuation already resumed")
      resumed := True
      resume("Ada")
  action()

pub fun resume-once-guard(k : (string) -> exn string) : exn string
  var used := False
  fun call-once(arg : string)
    if used then throw("continuation already resumed")
    used := True
    k(arg)
  val _ = call-once("Ada")
  call-once("Grace")

pub fun main()
  println(handle-ask-name(greet-user))
  match try({ resume-once-guard(fn(s) "Hello " ++ s) })
    Ok(msg) -> println(msg)
    Error(err) -> println("error: " ++ err.message)
