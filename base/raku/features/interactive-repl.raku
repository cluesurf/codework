# Interactive Raku REPL: run `raku` with no arguments
#   > my $x = 21
#   21
#   > $x * 2
#   42
use MONKEY-SEE-NO-EVAL;

my @prompts = 'my $x = 21', '$x * 2';
say EVAL(@prompts.join(";\n"));
