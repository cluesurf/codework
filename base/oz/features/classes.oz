local
   class BankAccount
      attr owner balance
      meth init(Owner Balance)
         owner := Owner
         balance := Balance
      end
      meth deposit(Amount $)
         balance := @balance + Amount
         @balance
      end
      meth getBalance($)
         @balance
      end
   end
   Alice = {New BankAccount init("Alice" 100)}
   Bob = {New BankAccount init("Bob" 20)}
   Updated = {Alice deposit(50 $)}
in
   {System.show Updated}
   {System.show {Bob getBalance($)}}
end
