class BankAccount
  attr_reader :owner, :balance

  def initialize(owner, balance)
    @owner = owner
    @balance = balance
  end

  def deposit(amount)
    @balance += amount
  end
end

alice = BankAccount.new("Alice", 100)
bob = BankAccount.new("Bob", 20)

puts alice.deposit(50)
puts bob.balance
