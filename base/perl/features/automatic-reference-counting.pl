use v5.40;

package TrackedBuffer {
    sub new($class, $label, $log) {
        return bless { label => $label, log => $log }, $class;
    }

    sub DESTROY($self) {
        push @{ $self->{log} }, "deinit:$self->{label}";
    }
}

my @log;
my $first = TrackedBuffer->new("alpha", \@log);
my $second = $first;

undef $first;
say scalar(@log);

undef $second;
say join(", ", @log);
