use code;

sub MAIN(Str $input-file, Int $top-count = 10) {
    my $text = $input-file.IO.slurp(:enc<utf8-c8>);
    my ($entries, $total-words, $unique-words) = count-words($text, $top-count);
    for @$entries -> $pair {
        say "{$pair.key} {$pair.value}";
    }
    say "total $total-words unique $unique-words";
}
