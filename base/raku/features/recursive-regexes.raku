my regex balanced {
    '(' [ <-[()]>+ | <&balanced> ]* ')'
}

sub is-balanced(Str $text --> Bool) {
    so $text ~~ /^ <&balanced> $/
}

say is-balanced('(a(b(c)))');
say is-balanced('(a(b)');
