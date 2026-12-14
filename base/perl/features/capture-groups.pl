use v5.40;

sub reformat($date) {
    return $date =~ /^(\d{4})-(\d{2})-(\d{2})$/ ? "$2/$3/$1" : undef;
}

say reformat("2026-12-13");
say reformat("1999-01-05");
