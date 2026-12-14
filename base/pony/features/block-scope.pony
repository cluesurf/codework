primitive ScopeDemo
  fun block_scope_demo(): (I64, I64) =>
    let total: I64 = 10
    // Pony disallows shadowing an outer name directly in a nested block;
    // a non-capturing closure or primed local confines the inner binding.
    let inner_total: I64 =
      {(): I64 =>
        let total: I64 = 25
        total
      }()
    (inner_total, total)

actor Main
  new create(env: Env) =>
    (let inner_total, let outer_total) = ScopeDemo.block_scope_demo()
    env.out.print(inner_total.string() + ", " + outer_total.string()) // 25, 10
