Package names!

# Mangle provides no built-in clock, filesystem, or environment I/O.
Decl raw_name(S) bound [/string].
Decl normalize_name(Input, Output) bound [/string, /string].

raw_name(" Ada ").

normalize_name(Input, Output) :-
  raw_name(Input),
  Output = fn:string:replace(Input, " ", "", -1).
