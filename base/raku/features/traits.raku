role Summarizable {
    method summary(--> Str) { … }
}

class Article does Summarizable {
    has Str $.title is required;
    method summary(--> Str) { "Article: $.title" }
}

sub printSummary(Summarizable $item --> Str) {
    $item.summary
}

say printSummary(Article.new(title => 'Notes'));
