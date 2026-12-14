(* Prefix operator heads and @ apply functions before their operands *)
computeScaled[first_, second_, factor_] :=
  Times[Plus[first, second], factor];

Print @ computeScaled[3, 4, 5]; (* 35 *)
Print @ computeScaled[2, 6, 3]; (* 24 *)
