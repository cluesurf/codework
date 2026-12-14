---- MODULE SelectiveImports ----
LOCAL Stats == INSTANCE StatsModule

Min(a, b) == Stats!Min(a, b)
Max(a, b) == Stats!Max(a, b)

Result == Min(3, 7)
\* Abs(-3) is unbound because only Min and Max are exposed.
====
