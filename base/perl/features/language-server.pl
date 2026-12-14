# PerlNavigator / Perl::LanguageServer (LSP) reports hover info
# and resolves go-to-definition directly to greet below.
use v5.40;

sub greet($name) {
    return "Hello, $name!";
}

say greet("Ada");
