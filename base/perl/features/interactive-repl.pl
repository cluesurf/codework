# Interactive Perl REPL: perl -de 1   (or: re.pl via Devel::REPL)
#   DB<1> $x = 21
#   DB<2> print $x * 2
#   42
use v5.40;

my @prompts = ('$x = 21', '$x * 2');
my $result;
for my $line (@prompts) {
    $result = eval "package ReplSession; no strict 'vars'; $line";
    die $@ if $@;
}
say $result;
