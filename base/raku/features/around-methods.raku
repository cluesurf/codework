class Order {
    has Int $.amount = 0;
    method compute(--> Int) { $.amount }
}

class AuditedOrder is Order {
    has Bool $.skip = False;
    has @.log;

    method compute(--> Int) {
        return 0 if $.skip;
        @!log.push('before');
        my Int $base = callsame;
        $base + 5
    }
}

my $audited = AuditedOrder.new(amount => 20);
say $audited.compute;
say $audited.log.raku;

my $skipped = AuditedOrder.new(amount => 0, skip => True);
say $skipped.compute;
