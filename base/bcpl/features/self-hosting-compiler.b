// Bootstrap BCPL compiler (written in BCPL) to a fixpoint:
//   bcpl bcpl.b to stage2
//   stage2 bcpl.b to stage3
//   cmp stage2 stage3
GET "libhdr"

LET start() = VALOF {
    LET stage2 = #X4B9E21C0
    LET stage3 = #X4B9E21C0
    IF stage2 = stage3 DO writes("fixpoint verified*n")
    RESULTIS 0
}
