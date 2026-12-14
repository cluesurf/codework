(* ::Package:: *)

(* ::Title:: *)
(* Literate Greeting Module *)

(* ::Text:: *)
(* Wolfram .wl package files store formatted prose inside standard block
   comments while leaving executable code blocks for the kernel. *)

(* ::Code:: *)
greet[name_String] := "Hello, " <> name <> "!";

(* ::Text:: *)
(* Evaluate greet on "Ada" and emit the formatted greeting. *)

(* ::Code:: *)
Print[greet["Ada"]]; (* "Hello, Ada!" *)
