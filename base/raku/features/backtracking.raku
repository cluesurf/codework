my %allowed = blue => True;
my Str $chosen = '';

my regex color-query {
    :my $candidate;
    [ { $candidate = 'red' }
    || { $candidate = 'green' }
    || { $candidate = 'blue' }
    ]
    <?{ %allowed{$candidate}:exists }>
    { $chosen = $candidate }
}

'' ~~ &color-query;
say $chosen;
