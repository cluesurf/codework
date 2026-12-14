use v5.40;

package Printable {
    sub print_label($self) { return "label"; }
}

package Serializable {
    sub to_bytes($self) { return [1, 2]; }
}

package Document {
    our @ISA = qw(Printable Serializable);
    sub new($class) { return bless {}, $class; }
}

my $document = Document->new();
say $document->print_label();
say join(", ", @{ $document->to_bytes() });
