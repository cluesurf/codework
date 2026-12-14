classdef BankAccount < handle
    properties
        owner (1,1) string
        balance (1,1) double
    end

    methods
        function obj = BankAccount(owner, balance)
            obj.owner = owner;
            obj.balance = balance;
        end

        function updated = deposit(obj, amount)
            obj.balance = obj.balance + amount;
            updated = obj.balance;
        end
    end
end
