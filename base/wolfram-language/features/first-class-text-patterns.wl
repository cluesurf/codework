(* StringExpression patterns are ordinary runtime values composed with ~~ *)
digits = DigitCharacter ..;
pair = digits ~~ "x" ~~ digits;

matchPair[text_String] := First[StringCases[text, pair], None];

Print[matchPair["size 1920x1080"]]; (* "1920x1080" *)
Print[matchPair["size wide"]];      (* None *)
