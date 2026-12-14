(* Quantity tracks physical dimensions and rejects incompatible unit addition *)
distance = Quantity[100.0, "Meters"];
duration = Quantity[10.0, "Seconds"];
speed = distance / duration;

Print[speed];                                (* Quantity[10., "Meters"/"Seconds"] *)
Print[CompatibleUnitQ["Meters", "Seconds"]]; (* False *)
Print[Check[Quantity[5.0, "Meters"] + Quantity[2.0, "Seconds"], "unit mismatch"]];
