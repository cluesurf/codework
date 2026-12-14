(* Postfix // applies trailing operators left to right *)
computeScaled[first_, second_, factor_] :=
  first // (# + second &) // (# * factor &);

Print[computeScaled[3, 4, 5]]; (* 35 *)
Print[computeScaled[2, 6, 3]]; (* 24 *)
