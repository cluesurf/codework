(* Literal constants match directly in pattern heads before the fallback *)
httpLabel[200] := "ok";
httpLabel[404] := "not_found";
httpLabel[500] := "server_error";
httpLabel[_] := "other";

Print[httpLabel /@ {200, 404, 500, 418}]; (* {"ok", "not_found", "server_error", "other"} *)
