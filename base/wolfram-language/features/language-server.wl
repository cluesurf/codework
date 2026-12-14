(* Official Wolfram LSP server paclet provides hover signatures and go-to-definition:
   PacletInstall["LSPServer"]
   wolframscript -code 'Needs["LSPServer`"]; StartServer[]' *)
greet::usage = "greet[name] returns a greeting string for name.";
greet[name_String] := "Hello, " <> name <> "!";

Print[greet["Ada"]]; (* "Hello, Ada!" *)
