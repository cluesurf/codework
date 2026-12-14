# Tcl compiles proc bodies to internal bytecode executed by the Tcl VM
proc hello {} {
    puts "Hello, Ada!"
}

hello
puts "bytecodeBytes=[string length [tcl::unsupported::disassemble proc hello]]"
