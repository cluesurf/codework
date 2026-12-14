module classes;
    class BankAccount;
        string owner;
        int balance;

        function new(string owner_name, int initial_balance);
            owner = owner_name;
            balance = initial_balance;
        endfunction

        function int deposit(int amount);
            balance += amount;
            return balance;
        endfunction
    endclass

    initial begin
        automatic BankAccount alice = new("Alice", 100);
        automatic BankAccount bob = new("Bob", 20);
        automatic int updated_alice = alice.deposit(50);
        $display("alice=%0d bob=%0d", updated_alice, bob.balance);
    end
endmodule
