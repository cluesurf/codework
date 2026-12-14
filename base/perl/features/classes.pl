use v5.40;
use feature "class";
no warnings "experimental::class";

class BankAccount {
    field $owner   :param :reader;
    field $balance :param :reader;

    method deposit($amount) {
        $balance += $amount;
        return $balance;
    }
}

my $alice = BankAccount->new(owner => "Alice", balance => 100);
my $bob   = BankAccount->new(owner => "Bob",   balance => 20);

say $alice->deposit(50);
say $bob->balance();
