// Compile to portable YARA VM bytecode: yarac hello.yar hello.yarc
// Execute compiled bytecode: yara -C hello.yarc input.bin
rule HelloAdaBytecode
{
    strings:
        $hello = "Hello, Ada!"
    condition:
        $hello
}
