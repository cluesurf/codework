procedure Class_Invariants with SPARK_Mode => On is
   package Accounts is
      type Account is tagged private with
         Default_Initial_Condition => Balance (Account) = 0;

      function Balance (Self : Account) return Integer;
      function Create (Initial : Natural) return Account with
         Post => Balance (Create'Result) = Initial;

      procedure Deposit (Self : in out Account; Amount : Natural) with
         Pre  => Balance (Self) <= Integer'Last - Amount,
         Post => Balance (Self) = Balance (Self)'Old + Amount;

      procedure Withdraw (Self : in out Account; Amount : Natural) with
         Pre  => Amount <= Balance (Self),
         Post => Balance (Self) = Balance (Self)'Old - Amount;
   private
      type Account is tagged record
         Amount : Integer := 0;
      end record with
         Type_Invariant => Account.Amount >= 0;
   end Accounts;

   package body Accounts is
      function Balance (Self : Account) return Integer is (Self.Amount);
      function Create (Initial : Natural) return Account is (Amount => Initial);

      procedure Deposit (Self : in out Account; Amount : Natural) is
      begin
         Self.Amount := Self.Amount + Amount;
      end Deposit;

      procedure Withdraw (Self : in out Account; Amount : Natural) is
      begin
         Self.Amount := Self.Amount - Amount;
      end Withdraw;
   end Accounts;

   Acc : Accounts.Account := Accounts.Create (10);
begin
   Acc.Withdraw (4);
   pragma Assert (Acc.Balance = 6);
   -- Acc.Withdraw (15) fails precondition / invariant verification.
end Class_Invariants;
