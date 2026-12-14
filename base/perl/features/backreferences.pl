use v5.40;

sub find_duplicate($text) {
    return $text =~ /\b([a-z]+)\s+\1\b/ ? $1 : undef;
}

say find_duplicate("the the cat") // "none";
say find_duplicate("the cat sat") // "none";
