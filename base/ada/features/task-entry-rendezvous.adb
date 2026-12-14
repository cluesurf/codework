with Ada.Text_IO;

procedure Task_Entry_Rendezvous is
   task Accumulator is
      entry Add (X : Integer; Total : out Integer);
      entry Stop;
   end Accumulator;

   task body Accumulator is
      Running_Total : Integer := 0;
   begin
      loop
         select
            accept Add (X : Integer; Total : out Integer) do
               Running_Total := Running_Total + X;
               Total := Running_Total;
            end Add;
         or
            accept Stop;
            exit;
         end select;
      end loop;
   end Accumulator;

   Result : Integer;
begin
   Accumulator.Add (5, Result);
   Accumulator.Add (7, Result);
   Accumulator.Stop;
   Ada.Text_IO.Put_Line (Integer'Image (Result));
end Task_Entry_Rendezvous;
