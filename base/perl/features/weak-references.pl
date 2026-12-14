use v5.40;
use Scalar::Util qw(weaken);

my $strong_node = { label => "cache" };
my $weak_node = $strong_node;
weaken($weak_node);

say defined($weak_node) ? $weak_node->{label} : "none";

undef $strong_node;
say defined($weak_node) ? $weak_node->{label} : "none";
