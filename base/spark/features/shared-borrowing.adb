with Ada.Unchecked_Deallocation;

procedure Shared_Borrowing with SPARK_Mode => On is
   type Int_Ptr is access Integer;

   procedure Free is new Ada.Unchecked_Deallocation (Integer, Int_Ptr);

   Score : Int_Ptr := new Integer'(10);
   Total : Integer;
begin
   declare
      Ref_A : access constant Integer := Score;
      Ref_B : access constant Integer := Score;
   begin
      Total := Ref_A.all + Ref_B.all;
      -- Score.all := 20; -- SPARK borrow error while Ref_A and Ref_B are live.
   end;
   pragma Assert (Total = 20);
   Free (Score);
end Shared_Borrowing;
