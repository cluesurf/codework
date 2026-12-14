with Ada.Text_IO;

procedure Inout_Exclusive_Parameters is
   procedure Deposit (Account_Balance : in out Integer; Amount : Integer) is
   begin
      Account_Balance := Account_Balance + Amount;
   end Deposit;

   procedure Transfer
     (Source : in out Integer;
      Target : in out Integer;
      Amount : Integer)
   is
   begin
      Source := Source - Amount;
      Target := Target + Amount;
   end Transfer;

   Balance : Integer := 100;
   Savings : Integer := 50;
begin
   Deposit (Balance, 40);
   Ada.Text_IO.Put_Line (Integer'Image (Balance));
   -- Transfer (Balance, Balance, 10);  -- Ada RM 6.4.1 anti-aliasing error
   Transfer (Balance, Savings, 10);
   Ada.Text_IO.Put_Line (Integer'Image (Balance) & " /" & Integer'Image (Savings));
end Inout_Exclusive_Parameters;
