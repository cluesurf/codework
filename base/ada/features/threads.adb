with Ada.Text_IO;

procedure Threads is
   type Int_Array is array (Positive range <>) of Integer;

   task type Sum_Worker
     (Data : access constant Int_Array;
      Slot : access Integer);

   task body Sum_Worker is
      Local_Sum : Integer := 0;
   begin
      for Value of Data.all loop
         Local_Sum := Local_Sum + Value;
      end loop;
      Slot.all := Local_Sum;
   end Sum_Worker;

   Left_Data   : aliased constant Int_Array := (1, 2, 3);
   Right_Data  : aliased constant Int_Array := (4, 5, 6);
   Left_Total  : aliased Integer := 0;
   Right_Total : aliased Integer := 0;
begin
   -- Exiting the declare block deterministically joins both OS worker tasks.
   declare
      Worker_A : Sum_Worker (Left_Data'Access, Left_Total'Access);
      Worker_B : Sum_Worker (Right_Data'Access, Right_Total'Access);
      pragma Unreferenced (Worker_A, Worker_B);
   begin
      null;
   end;
   Ada.Text_IO.Put_Line (Integer'Image (Left_Total + Right_Total));
end Threads;
