class BankAccount {
    has Str $.owner   is required;
    has Int $.balance = 0;

    method deposit(Int $amount --> Int) {
        $!balance += $amount;
        $!balance
    }
}

my $alice = BankAccount.new(owner => 'Alice', balance => 100);
my $bob   = BankAccount.new(owner => 'Bob',   balance => 20);

say $alice.deposit(50);
say $bob.balance;
