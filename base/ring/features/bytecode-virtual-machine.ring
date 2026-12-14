// Compile to portable Ring VM bytecode: ring -go hello.ring -> hello.ringo
// Execute bytecode on the managed VM:   ring hello.ringo
func hello(name)
    see "Hello, " + name + "!" + nl

hello("Ada")
