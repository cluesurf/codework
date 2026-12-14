# RakuNavigator (LSP) provides hover type info and go-to-definition
# for typed Raku declarations such as greet below.

sub greet(Str:D $name --> Str:D) is export {
    "Hello, $name!"
}

say greet('Ada');
