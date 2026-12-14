use v5.40;

package DynamicProxy {
    our $AUTOLOAD;

    sub new($class) { return bless {}, $class; }

    sub AUTOLOAD {
        my ($self, @arguments) = @_;
        my ($method) = $AUTOLOAD =~ /([^:]+)\z/;
        return if $method eq "DESTROY";
        return "called:$method(" . join(", ", @arguments) . ")";
    }
}

my $proxy = DynamicProxy->new();
say $proxy->fetchUser(42);
say $proxy->ping();
