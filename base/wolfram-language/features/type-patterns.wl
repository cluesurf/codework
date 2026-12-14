(* Typed blanks match expressions by their runtime head *)
describeAny[number_Integer] := number * 2;
describeAny[text_String] := StringLength[text];
describeAny[_] := 0;

Print[describeAny[21]];      (* 42 *)
Print[describeAny["hello"]]; (* 5 *)
Print[describeAny[True]];    (* 0 *)
