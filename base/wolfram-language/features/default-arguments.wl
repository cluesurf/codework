(* Optional patterns provide default values when trailing arguments are omitted *)
greet[name_String, punctuation_String : "!"] :=
  "Hello, " <> name <> punctuation;

Print[greet["Ada"]];      (* "Hello, Ada!" *)
Print[greet["Ada", "?"]]; (* "Hello, Ada?" *)
