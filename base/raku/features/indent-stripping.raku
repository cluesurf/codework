sub build-poem(--> Str) {
    my Str $poem = q:to/END/;
        first
          second
        END
    $poem
}

my Str $poem = build-poem();
say $poem.lines.Array.raku;
say $poem.starts-with('first');
