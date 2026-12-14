final class BankAccount {
  public function __construct(
    public string $owner,
    public int $balance,
  ) {}

  public function deposit(int $amount): int {
    $this->balance += $amount;
    return $this->balance;
  }
}

<<__EntryPoint>>
function main(): void {
  $alice = new BankAccount('Alice', 100);
  $bob = new BankAccount('Bob', 20);
  echo $alice->deposit(50) . "\n";
  echo $bob->balance . "\n";
}
