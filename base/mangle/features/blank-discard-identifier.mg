Decl sample_pair(P) bound [fn:Pair(/string, /number)].
sample_pair(fn:pair("ignored", 42)).

# `_` discards the first tuple element without creating a binding.
second_value(Second) :-
  sample_pair(Pair),
  :match_pair(Pair, _, Second).
