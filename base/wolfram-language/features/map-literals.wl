(* <| key -> value |> constructs an inline Association literal *)
ports = <|"http" -> 80, "https" -> 443, "ssh" -> 22|>;
lookupPort[service_String] := ports[service];

Print[lookupPort["https"]]; (* 443 *)
Print[lookupPort["ssh"]];   (* 22 *)
