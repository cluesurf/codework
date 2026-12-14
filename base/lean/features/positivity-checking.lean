-- Strictly positive recursive occurrences are accepted by the kernel.
inductive Tree where
  | node (children : List Tree)

-- A negative self-occurrence such as:
--   inductive Bad where | wrap (fn : Bad → Bool)
-- is rejected by Lean's strict positivity checker to preserve logical consistency.
def leaf : Tree :=
  .node []
