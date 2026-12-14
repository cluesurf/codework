// Compile to portable Cintcode bytecode: bcpl hello.b to hello
// Run on the Cintsys VM: cintsys -c hello
GET "libhdr"

LET start() = VALOF {
    writes("Hello, Ada!*n")
    RESULTIS 0
}
