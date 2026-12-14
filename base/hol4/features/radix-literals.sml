open HolKernel boolLib bossLib ASCIInumbersTheory;

(* HOL4 parses binary (0b) and hex (0x) directly; ASCIInumbersTheory handles octal. *)
val radix_equal = prove (
  ``(0b101010n = 42) /\ (num_from_oct_string "52" = 42) /\ (0x2An = 42)``,
  EVAL_TAC
);

val mlHex = 0x2A
val mlBin = valOf (StringCvt.scanString (Int.scan StringCvt.BIN) "101010")
val mlOct = valOf (StringCvt.scanString (Int.scan StringCvt.OCT) "52")
val allEqual = (mlBin = 42) andalso (mlOct = 42) andalso (mlHex = 42)
