(* Postfix // pipes each stage output into the next transformation *)
normalizeName[raw_String] :=
  raw //
    StringTrim //
    StringSplit //
    Map[Capitalize] //
    (StringRiffle[#, " "] &);

Print[normalizeName[" ada lovelace "]]; (* "Ada Lovelace" *)
