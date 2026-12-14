(* Contexts isolate identically named symbols under backtick-qualified paths *)
Begin["Csv`"];
format[items_List] := StringRiffle[items, ","];
End[];

Begin["Tsv`"];
format[items_List] := StringRiffle[items, "\t"];
End[];

Print[Csv`format[{"a", "b"}]]; (* "a,b" *)
Print[Tsv`format[{"a", "b"}]]; (* "a\tb" *)
