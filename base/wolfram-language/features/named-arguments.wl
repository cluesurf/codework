(* Options and OptionsPattern accept named rules in any call-site order *)
Options[connect] = {
  "host" -> "localhost",
  "port" -> 80,
  "tls" -> False
};

connect[OptionsPattern[]] := Module[{scheme, host, port},
  scheme = If[TrueQ[OptionValue["tls"]], "https", "http"];
  host = OptionValue["host"];
  port = OptionValue["port"];
  scheme <> "://" <> host <> ":" <> IntegerString[port]
];

Print[connect["tls" -> True, "port" -> 443, "host" -> "example.com"]];
