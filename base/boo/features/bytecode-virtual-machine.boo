# Compile to portable CIL bytecode (.exe) and run on the Mono / .NET CLR virtual machine:
# booc -o:hello.exe bytecode-virtual-machine.boo
# mono hello.exe
import System

greeting = "Hello, Ada!"
Console.WriteLine(greeting)
