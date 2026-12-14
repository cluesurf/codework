vim9script

# Vim9 compiles :def functions into managed bytecode instructions
def Hello(): void
    echo 'Hello, Ada!'
enddef

Hello()
# Inspect bytecode with :disassemble Hello
