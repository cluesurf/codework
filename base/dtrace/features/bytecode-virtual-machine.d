/* Compiles to verified DIF bytecode executed by the kernel DTrace VM
 * Inspect disassembly with: dtrace -S -s hello.d */
#pragma D option quiet

BEGIN
{
    printf("Hello, Ada!\n");
    exit(0);
}
