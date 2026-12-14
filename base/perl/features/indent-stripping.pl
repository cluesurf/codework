use v5.40;

sub build_poem() {
    my $poem = <<~'END';
        first
          second
        END
    return $poem;
}

my $poem = build_poem();
my @lines = split /\n/, $poem;
say join(" | ", @lines);
say substr($poem, 0, 5) eq "first" ? "true" : "false";
