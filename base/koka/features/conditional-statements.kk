pub fun record-sign(n : int, log : ref<h, list<string>>) : <read<h>,write<h>> ()
  if n > 0 then
    log := !log ++ ["pos"]
  else if n == 0 then
    log := !log ++ ["zero"]
  else
    log := !log ++ ["neg"]

pub fun main()
  val log = ref(Nil)
  record-sign(4, log)
  record-sign(0, log)
  record-sign(-9, log)
  println((!log).join(", "))
