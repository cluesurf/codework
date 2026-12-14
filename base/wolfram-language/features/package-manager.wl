(* PacletInfo.wl manifest consumed by Wolfram's built-in Paclet Manager *)
(* Build with: Needs["PacletTools`"]; PacletBuild["hello-demo"] *)
manifest = PacletObject[<|
  "Name" -> "hello-demo",
  "Version" -> "0.1.0",
  "WolframVersion" -> "14.0+",
  "Extensions" -> {
    {"Kernel", "Root" -> "Kernel", "Context" -> {"HelloDemo`"}}
  }
|>];

Print[manifest["Name"]];    (* "hello-demo" *)
Print[manifest["Version"]]; (* "0.1.0" *)
