$( Zero ambient I/O: Metamath kernel has no clock, disk, or env primitives $)
$c str |- = normalize_name ( ) "Ada" "_Ada_" $.
$v s r1 r2 $.
vs $f str s $.
vr1 $f str r1 $.
vr2 $f str r2 $.

norm-ada $a |- normalize_name ( "_Ada_" ) = "Ada" $.
${
  det.1 $e |- normalize_name ( s ) = r1 $.
  det.2 $e |- normalize_name ( s ) = r2 $.
  norm-det $a |- r1 = r2 $.
$}
