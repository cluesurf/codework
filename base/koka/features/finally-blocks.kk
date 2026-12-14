pub fun run-with-cleanup(should-fail : bool, log : ref<h, list<string>>) : <exn,read<h>,write<h>> ()
  log := !log ++ ["open"]
  with finally { log := !log ++ ["closed"] }
  if should-fail then
    throw("operation failed")

pub fun main()
  val ok-log = ref(Nil)
  val _ = try({ run-with-cleanup(False, ok-log) })
  println((!ok-log).join(", "))
  val err-log = ref(Nil)
  val _ = try({ run-with-cleanup(True, err-log) })
  println((!err-log).join(", "))
