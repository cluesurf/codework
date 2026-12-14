use v5.40;
use feature "class";
no warnings "experimental::class";

class SecretCounter {
    field $count = 0;

    method next() {
        $count += 1;
        return $count;
    }
}

my $counter = SecretCounter->new();
say $counter->next();
say $counter->next();
# Direct access to $count outside SecretCounter is a compile-time error.
