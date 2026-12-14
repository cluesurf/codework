(* Fixing the prefix slot specializes a two-argument function *)
formatTag[prefix_String, text_String] := prefix <> text;
infoLog = formatTag["[info] ", #] &;

Print[infoLog["ready"]]; (* "[info] ready" *)
