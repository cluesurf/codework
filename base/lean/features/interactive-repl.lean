-- Interactive session commands evaluated via Lean's `repl` package (`lake exe repl`)
-- or live `#eval` commands in an editor session:
def x : Nat := 21
def doubled : Nat := x * 2

#guard doubled == 42
