struct Account
  getter id : Int32

  def initialize(@id : Int32)
  end
end

struct Customer
  getter id : Int32

  def initialize(@id : Int32)
  end
end

def close_account(account : Account) : String
  "closed-#{account.id}"
end

puts close_account(Account.new(1))
# close_account(Customer.new(1)) would fail to compile
