effect State(s) where {
  get : () -> s
  put : (s) -> Unit
}

run-state(init, body) = handle body() {
  | return value -> fn(_) -> value
  | get() resume k -> fn(s) -> k(s)(s)
  | put(next-s) resume k -> fn(_) -> k(())(next-s)
}(init)

example() = {
  let base = 10
  let next = base + 5
  -- Reassigning base is rejected; controlled updates use State
  let counter = run-state(0, fn() -> {
    put(get() + 1)
    put(get() + 1)
    get()
  })
  (next, counter)
}
