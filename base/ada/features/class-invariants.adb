pragma Assertion_Policy (Check);

with Ada.Assertions;
with Ada.Text_IO;

procedure Class_Invariants is
   package Accounts is
      type Account is private
        with Type_Invariant => Get_Balance (Account) >= 0;

      function Create (Initial : Integer) return Account;
      function Get_Balance (Self : Account) return Integer;
      procedure Deposit (Self : in out Account; Amount : Natural);
      procedure Withdraw (Self : in out Account; Amount : Natural);
   private
      type Account is record
         Balance : Integer := 0;
      end record;
   end Accounts;

   package body Accounts is
      function Create (Initial : Integer) return Account is
        (Account'(Balance => Initial));

      function Get_Balance (Self : Account) return Integer is (Self.Balance);

      procedure Deposit (Self : in out Account; Amount : Natural) is
      begin
         Self.Balance := Self.Balance + Amount;
      end Deposit;

      procedure Withdraw (Self : in out Account; Amount : Natural) is
      begin
         Self.Balance := Self.Balance - Amount;
      end Withdraw;
   end Accounts;

   Acc : Accounts.Account := Accounts.Create (10);
begin
   Accounts.Withdraw (Acc, 4);
   Ada.Text_IO.Put_Line (Integer'Image (Accounts.Get_Balance (Acc)));
   begin
      Accounts.Withdraw (Acc, 15);
   exception
      when Ada.Assertions.Assertion_Error =>
         Ada.Text_IO.Put_Line ("invariant violation");
   end;
end Class_Invariants;
