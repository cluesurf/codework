(* RegularExpression wraps PCRE patterns for StringMatchQ *)
semverPattern = RegularExpression["^\\d+\\.\\d+\\.\\d+$"];
matches[text_String] := StringMatchQ[text, semverPattern];

Print[matches["1.4.2"]]; (* True *)
Print[matches["v1.4"]];  (* False *)
