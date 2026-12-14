use v5.40;

package ScopeGuard {
    sub new($class, $name, $log) {
        return bless { name => $name, log => $log }, $class;
    }

    sub active($self) { return defined($self->{name}); }

    sub DESTROY($self) {
        push @{ $self->{log} }, "drop:$self->{name}";
    }
}

sub run_nested($log) {
    my $outer = ScopeGuard->new("outer", $log);
    {
        my $inner = ScopeGuard->new("inner", $log);
        $inner->active();
    }
    $outer->active();
}

my @log;
run_nested(\@log);
say join(", ", @log);
