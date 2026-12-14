Decl flag(Name, Value) bound [/name, fn:Union(/true, /false)].

flag(/is_ready, /true).
flag(/has_error, /false).

# Distinct name constants /true and /false never conflate with integer 1.
ready_without_error(/true) :-
  flag(/is_ready, /true),
  !flag(/has_error, /true).

blocked_or_error(/true) :- flag(/is_ready, /false).
blocked_or_error(/true) :- flag(/has_error, /true).
