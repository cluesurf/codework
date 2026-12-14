module mem.raii
exports { @run_guards }
imports { }
digest "0000000000000000"

struct TScopeGuard { name: str, log: mutborrow Vec<str> }

fn @drop_guard(g: own TScopeGuard) -> unit {
bb0:
  %entry: str = str.concat { lhs=const.str "drop:", rhs=getfield { obj=%g, field=name } }
  vec.push { vec=getfield { obj=%g, field=log }, val=%entry }
  ret unit
}

fn @run_guards(log: mutborrow Vec<str>) -> unit {
bb0:
  %outer: own TScopeGuard = new TScopeGuard { name=const.str "outer", log=%log }
  %inner: own TScopeGuard = new TScopeGuard { name=const.str "inner", log=%log }
  // Deterministic reverse-order drops append ["drop:inner", "drop:outer"]
  call @drop_guard { g=move %inner }
  call @drop_guard { g=move %outer }
  ret unit
}
