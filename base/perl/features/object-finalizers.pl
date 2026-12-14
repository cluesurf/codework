use v5.40;

package ResourceHandle {
    sub new($class, $on_finalize) {
        return bless { on_finalize => $on_finalize }, $class;
    }

    sub DESTROY($self) {
        $self->{on_finalize}->();
    }
}

my @cleanup_log;
my $handle = ResourceHandle->new(sub () { push @cleanup_log, "released"; });
undef $handle;

say join(", ", @cleanup_log);
