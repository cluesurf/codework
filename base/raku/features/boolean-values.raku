my Bool $is-ready  = True;
my Bool $has-error = False;

say $is-ready && !$has-error;
say !$is-ready || $has-error;
say (3 > 5);
say True ~~ Bool;
say 1 ~~ Bool;
