class BankAccount
  getter owner : String
  getter balance : Int32

  def initialize(@owner : String, @balance : Int32)
  end

  def deposit(amount : Int32) : Int32
    @balance += amount
  end
end

alice = BankAccount.new("Alice", 100)
bob = BankAccount.new("Bob", 20)

puts alice.deposit(50)
puts bob.balance
