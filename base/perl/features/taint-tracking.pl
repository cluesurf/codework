use v5.40;
use Scalar::Util qw(tainted);

# Run with Perl's built-in taint checker enabled: perl -T taint-tracking.pl report42
sub allow_alnum($input) {
    return $1 if $input =~ /\A([A-Za-z0-9]+)\z/;
    die "rejected invalid input\n";
}

sub exec_shell($command) {
    die "taint violation blocked\n" if tainted($command);
    return "allowed:$command";
}

my $user_arg = defined($ARGV[0]) ? $ARGV[0] : "report42";
try { exec_shell($user_arg); }
catch ($error) { chomp $error; say $error; }

my $clean = allow_alnum($user_arg);
say exec_shell($clean);
