effect yield<a>
  ctl yield(value : a) : ()

pub type fiber<a>
  Done
  Suspended(value : a, next : () -> fiber<a>)

pub fun start-fiber(action : () -> yield<a> ()) : fiber<a>
  with handler
    return(_) Done
    ctl yield(v) Suspended(v, fn() resume(()))
  action()

fun two-step() : yield<string> ()
  yield("step1")
  yield("step2")

pub fun run-two-step-fiber() : list<string>
  match start-fiber(two-step)
    Done -> Nil
    Suspended(first, resume-first) ->
      match resume-first()
        Done -> [first]
        Suspended(second, _) -> [first, second]

pub fun main()
  println(run-two-step-fiber().join(", "))
