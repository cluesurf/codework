# Inspect Perl VM optree bytecode: perl -MO=Concise hello.pl
# Execute on the Perl virtual machine: perl hello.pl
use v5.40;
use B::Concise;

sub hello() {
    say "Hello, Ada!";
}

hello();
