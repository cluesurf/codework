with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Classes is
   use Ada.Strings.Unbounded;

   package Banking is
      type Bank_Account is tagged record
         Owner   : Unbounded_String;
         Balance : Integer := 0;
      end record;

      function Deposit
        (Self   : in out Bank_Account;
         Amount : Integer) return Integer;
   end Banking;

   package body Banking is
      function Deposit
        (Self   : in out Bank_Account;
         Amount : Integer) return Integer
      is
      begin
         Self.Balance := Self.Balance + Amount;
         return Self.Balance;
      end Deposit;
   end Banking;

   Alice   : Banking.Bank_Account := (To_Unbounded_String ("Alice"), 100);
   Bob     : constant Banking.Bank_Account := (To_Unbounded_String ("Bob"), 20);
   Updated : Integer;
begin
   Updated := Alice.Deposit (50);
   Ada.Text_IO.Put_Line
     (Integer'Image (Updated) & " bob=" & Integer'Image (Bob.Balance));
end Classes;
