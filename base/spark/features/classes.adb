with Ada.Strings.Bounded;

procedure Classes with SPARK_Mode => On is
   package Owner_Strings is new
     Ada.Strings.Bounded.Generic_Bounded_Length (Max => 16);

   package Accounts is
      type Bank_Account is tagged record
         Owner   : Owner_Strings.Bounded_String;
         Balance : Natural := 0;
      end record;

      procedure Deposit
        (Self    : in out Bank_Account;
         Amount  : Natural;
         Updated : out Natural)
      with
         Pre  => Self.Balance <= Natural'Last - Amount,
         Post => Self.Balance = Self.Balance'Old + Amount
                 and then Updated = Self.Balance;
   end Accounts;

   package body Accounts is
      procedure Deposit
        (Self    : in out Bank_Account;
         Amount  : Natural;
         Updated : out Natural) is
      begin
         Self.Balance := Self.Balance + Amount;
         Updated := Self.Balance;
      end Deposit;
   end Accounts;

   Alice : Accounts.Bank_Account :=
     (Owner => Owner_Strings.To_Bounded_String ("Alice"), Balance => 100);
   Bob   : Accounts.Bank_Account :=
     (Owner => Owner_Strings.To_Bounded_String ("Bob"), Balance => 20);
   New_Balance : Natural;
begin
   Alice.Deposit (50, New_Balance);
   pragma Assert (New_Balance = 150 and then Alice.Balance = 150);
   pragma Assert (Bob.Balance = 20);
end Classes;
