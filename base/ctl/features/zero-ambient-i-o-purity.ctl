-- Pure branching-time logic with zero ambient clock, file, or host I/O primitives
AG (raw = " Ada " -> normalize_name(raw) = "Ada")
AG (s1 = s2 -> normalize_name(s1) = normalize_name(s2))
EF (normalize_name(" Ada ") = "Ada")
