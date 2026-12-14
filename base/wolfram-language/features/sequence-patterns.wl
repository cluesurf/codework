(* BlankNullSequence (___) captures variable-length middle slices *)
endsSum[{first_, ___, last_}] := first + last;
endsSum[{only_}] := only;
endsSum[{}] := 0;

Print[endsSum[{10, 20, 30, 5}]]; (* 15 *)
Print[endsSum[{9}]];             (* 9 *)
Print[endsSum[{}]];              (* 0 *)
