classdef BankAccount < handle
  properties
    owner
    balance = 0
  endproperties
  methods
    function obj = BankAccount(owner, balance)
      obj.owner = owner;
      obj.balance = balance;
    endfunction
    function out = deposit(obj, amount)
      obj.balance += amount;
      out = obj.balance;
    endfunction
  endmethods
endclassdef

a = BankAccount("Ada", 100);
b = BankAccount("Lin", 20);
printf("a=%d b=%d\n", a.deposit(50), b.balance);
