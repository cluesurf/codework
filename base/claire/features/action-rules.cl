Cell <: object(val:integer = 0)
log:list<integer> := list<integer>()

watchValue() :: rule(
  c.val := v => (log :add v))

[main() : list<integer> ->
  let x := Cell() in
    (x.val := 42,
     log)] // list(42)
