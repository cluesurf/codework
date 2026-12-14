with Ada.Containers.Vectors;
with Ada.Text_IO;

procedure Memory_Safety is
   package Int_Vectors is new Ada.Containers.Vectors
     (Index_Type   => Natural,
      Element_Type => Integer);

   -- Read-only `in` view borrows Items without copying or allowing mutation.
   function Sum_Slice (Items : Int_Vectors.Vector) return Integer is
      Total : Integer := 0;
   begin
      for Value of Items loop
         Total := Total + Value;
      end loop;
      return Total;
   end Sum_Slice;

   Numbers : Int_Vectors.Vector;
   Total   : Integer;
begin
   Numbers.Append (2);
   Numbers.Append (4);
   Numbers.Append (6);
   Total := Sum_Slice (Numbers);
   Numbers.Append (8);
   Ada.Text_IO.Put_Line
     (Integer'Image (Total) & " len=" & Ada.Containers.Count_Type'Image (Numbers.Length));
end Memory_Safety;
