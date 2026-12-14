class BankAccount {
    [string]$Owner
    [int]$Balance

    BankAccount([string]$owner, [int]$balance) {
        $this.Owner = $owner
        $this.Balance = $balance
    }

    [int] Deposit([int]$amount) {
        $this.Balance += $amount
        return $this.Balance
    }
}

$alice = [BankAccount]::new('Alice', 100)
$bob = [BankAccount]::new('Bob', 20)

$alice.Deposit(50)
$bob.Balance
