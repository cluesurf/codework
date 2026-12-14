grammar KeyVal {
    token TOP   { <pair> }
    token pair  { <key> '=' <value> }
    token key   { <[A..Za..z_]> <[A..Za..z0..9_]>* }
    token value { \S+ }
}

my $match = KeyVal.parse('host=localhost');
say "key={$match<pair><key>} value={$match<pair><value>}";
say KeyVal.parse('=missing').defined;
