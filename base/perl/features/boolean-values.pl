use v5.40;
use builtin qw(is_bool);
no warnings "experimental::builtin";

my $is_ready  = true;
my $has_error = false;

say ($is_ready && !$has_error ? "true" : "false");
say (!$is_ready || $has_error ? "true" : "false");
say (is_bool($is_ready) ? "true" : "false");
say (is_bool(1) ? "true" : "false");
