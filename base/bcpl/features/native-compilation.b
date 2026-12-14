// Compile BCPL via SIAL/native code generator to a standalone binary
GET "libhdr"

LET start() = VALOF {
    writes("Hello, Ada!*n")
    RESULTIS 0
}
