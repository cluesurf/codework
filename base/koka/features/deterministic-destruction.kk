// `with finally` runs deterministic scope destructors in strict reverse initialization order.
pub fun with-scope-guard(
  name : string,
  log : ref<h, list<string>>,
  action : () -> <read<h>,write<h>|e> a
) : <read<h>,write<h>|e> a
  with finally { log := !log ++ ["drop:" ++ name] }
  action()

pub fun main()
  val log = ref(Nil)
  with-scope-guard("outer", log) fn()
    with-scope-guard("inner", log) fn()
      ()
  println((!log).join(", "))
