with Ada.Text_IO;

procedure Ranges is
   function Sum_Even_Range (Start, Stop, Step : Positive) return Natural is
      Total : Natural := 0;
   begin
      for Value in Start .. Stop loop
         if (Value - Start) mod Step = 0 then
            Total := Total + Value;
         end if;
      end loop;
      return Total;
   end Sum_Even_Range;
begin
   Ada.Text_IO.Put_Line (Natural'Image (Sum_Even_Range (2, 10, 2)));
end Ranges;
