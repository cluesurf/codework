procedure Threads with SPARK_Mode => On is
   type Int_Array is array (1 .. 3) of Integer;

   Left_Data  : constant Int_Array := (1, 2, 3);
   Right_Data : constant Int_Array := (4, 5, 6);
   Left_Sum   : Integer := 0;
   Right_Sum  : Integer := 0;
   Total      : Integer;
begin
   -- Exiting the declare block deterministically joins both OS tasks.
   declare
      task Worker_Left;
      task Worker_Right;

      task body Worker_Left is
      begin
         Left_Sum := Left_Data (1) + Left_Data (2) + Left_Data (3);
      end Worker_Left;

      task body Worker_Right is
      begin
         Right_Sum := Right_Data (1) + Right_Data (2) + Right_Data (3);
      end Worker_Right;
   begin
      null;
   end;
   Total := Left_Sum + Right_Sum;
   pragma Assert (Total = 21);
end Threads;
