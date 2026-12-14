(* Pattern-keyed rewrite rules attach directly to symbol fib as DownValues *)
fib[0] := 0;
fib[1] := 1;
fib[n_Integer /; n > 1] := fib[n - 1] + fib[n - 2];

Print[fib[6]];          (* 8 *)
Print[fib[x]];          (* fib[x] stays symbolic *)
Print[DownValues[fib]];
