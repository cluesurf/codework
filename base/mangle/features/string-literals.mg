Decl greeting(Text) bound [/string].

greeting("Hello, \"world\"\n").

check_greeting(Text) :-
  greeting(Text),
  :match_prefix(Text, "Hello").
