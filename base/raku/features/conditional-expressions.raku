sub classify(Numeric $temperature --> Str) {
    my Str $tier := $temperature >= 30 ?? 'hot'
                 !! $temperature >= 15 ?? 'mild'
                 !! 'cold';
    $tier
}

say classify(32);
say classify(20);
say classify(5);
