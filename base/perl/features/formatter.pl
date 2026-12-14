# Format into canonical Perl style: perltidy -b greet.pl
use v5.40;

sub greet($name) {
    return "Hello, $name!";
}

say greet("Ada");
