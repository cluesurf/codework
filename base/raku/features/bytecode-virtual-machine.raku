# Compile to portable MoarVM bytecode:
#   raku --target=mbc --output=hello.moarvm hello.raku
# Execute on the Rakudo / MoarVM virtual machine:
#   raku hello.raku

sub hello(--> Str) {
    'Hello, Ada!'
}

say hello();
say $*VM.name;
