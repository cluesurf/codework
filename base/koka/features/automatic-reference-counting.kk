// Perceus tracks reference counts statically and drops values deterministically at last use.
pub struct tracked-buffer
  label : string

pub fun release-when-unreferenced(
  refs : ref<h, int>,
  buf : tracked-buffer,
  log : ref<h, list<string>>
) : <read<h>,write<h>> ()
  refs := !refs - 1
  if !refs == 0 then
    log := !log ++ ["deinit:" ++ buf.label]

pub fun main()
  val log = ref(Nil)
  val buf = Tracked-buffer("alpha")
  val live-refs = ref(2)
  // Clearing first reference leaves `second` alive (`live-refs == 1`).
  release-when-unreferenced(live-refs, buf, log)
  println("after first: [" ++ (!log).join(", ") ++ "]")
  // Clearing second drops the final reference and triggers deinit deterministically.
  release-when-unreferenced(live-refs, buf, log)
  println("after second: [" ++ (!log).join(", ") ++ "]")
