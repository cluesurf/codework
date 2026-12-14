class Printable {
    method printLabel(--> Str) { 'label' }
}

class Serializable {
    method toBytes { [1, 2] }
}

class Document is Printable is Serializable {}

my $document = Document.new;
say $document.printLabel;
say $document.toBytes.raku;
