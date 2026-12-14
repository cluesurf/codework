my token ratchet-token      { 'a'+ 'ab' }
my regex backtracking-regex { 'a'+ 'ab' }

my $ratchet-match      = 'aaab' ~~ &ratchet-token;
my $backtracking-match = 'aaab' ~~ &backtracking-regex;

say $ratchet-match.defined ?? ~$ratchet-match !! 'no match';
say $backtracking-match.defined ?? ~$backtracking-match !! 'no match';
