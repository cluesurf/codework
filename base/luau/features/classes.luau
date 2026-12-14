--!strict
local BankAccount = {}
BankAccount.__index = BankAccount

export type BankAccount = typeof(setmetatable(
  {} :: { owner: string, balance: number },
  BankAccount
))

function BankAccount.new(owner: string, balance: number): BankAccount
  return setmetatable({ owner = owner, balance = balance }, BankAccount)
end

function BankAccount.deposit(self: BankAccount, amount: number): number
  self.balance += amount
  return self.balance
end

local alice = BankAccount.new("Alice", 100)
local bob = BankAccount.new("Bob", 20)
assert(alice:deposit(50) == 150 and bob.balance == 20)
print(alice.balance, bob.balance)
