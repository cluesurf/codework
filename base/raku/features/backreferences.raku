sub find-dup(Str $text --> Str) {
    if $text ~~ m/ << (<[a..z]>+) \s+ $0 >> / {
        return ~$0;
    }
    'none'
}

say find-dup('the the cat');
say find-dup('the cat sat');
