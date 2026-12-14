use v5.40;

# With CPAN Future::AsyncAwait installed:
#   use Future::AsyncAwait;
#   async sub fetch_greeting($name) {
#       my $resolved = await resolve_name($name);
#       return "Hello, $resolved!";
#   }

package DeferredFuture {
    sub new($class, $task) { return bless { task => $task }, $class; }
    sub then($self, $next) {
        return DeferredFuture->new(sub () { return $next->($self->await_result()); });
    }
    sub await_result($self) { return $self->{task}->(); }
}

sub resolve_name($name) {
    return DeferredFuture->new(sub () { return $name; });
}

sub fetch_greeting($name) {
    return resolve_name($name)->then(sub ($resolved) {
        return "Hello, $resolved!";
    });
}

say fetch_greeting("Ada")->await_result();
