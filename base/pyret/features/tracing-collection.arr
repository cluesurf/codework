data Cell:
  | cell(label :: String, ref next :: Option<Cell>)
end

tail = cell("tail", none)
middle = cell("middle", some(tail))
head = cell("head", some(middle))

fun make-orphan-cycle() block:
  orphan-a = cell("a", none)
  orphan-b = cell("b", some(orphan-a))
  orphan-a!{next: some(orphan-b)}
  nothing
end

# Tracing GC reclaims the unreachable orphan cycle while head stays live.
_ = make-orphan-cycle()

check:
  head.label is "head"
end
