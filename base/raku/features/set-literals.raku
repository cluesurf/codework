sub uniqueTagCount(--> Int) {
    my $tags = set <red blue red green>;
    $tags.elems
}

say uniqueTagCount();
