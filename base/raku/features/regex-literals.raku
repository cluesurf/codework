my Regex $semver = rx/^ \d+ '.' \d+ '.' \d+ $/;

sub matches(Str $text --> Bool) {
    so $text ~~ $semver
}

say matches('1.4.2');
say matches('v1.4');
