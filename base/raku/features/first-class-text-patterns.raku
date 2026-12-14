my Regex $digits = rx/ \d+ /;
my Regex $pair   = rx/ <$digits> 'x' <$digits> /;

sub match-pair(Str $text --> Str) {
    $text ~~ $pair ?? ~$/ !! 'no match'
}

say match-pair('size 1920x1080');
say match-pair('size wide');
