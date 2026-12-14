class SecretCounter {
    has Int $!count = 0;

    method next(--> Int) {
        $!count += 1;
        $!count
    }
}

my $counter = SecretCounter.new;
say $counter.next;
say $counter.next;
# $counter.count; # Private attribute $!count has no public accessor
