with Ada.Command_Line;
with Ada.Integer_Text_IO;
with Ada.Long_Float_Text_IO;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Main is
   function Img (Value : Natural) return String is
   begin
      return Ada.Strings.Fixed.Trim (Natural'Image (Value), Ada.Strings.Left);
   end Img;

   function Format_Fixed (Value : Long_Float) return String is
      Buf : String (1 .. 128);
   begin
      Ada.Long_Float_Text_IO.Put (To => Buf, Item => Value, Aft => 6, Exp => 0);
      return Ada.Strings.Fixed.Trim (Buf, Ada.Strings.Left);
   end Format_Fixed;

   type Float_Array is array (Natural range <>) of Long_Float;
   type Float_Array_Access is access Float_Array;

   procedure Free is new Ada.Unchecked_Deallocation (Float_Array, Float_Array_Access);

   File  : Ada.Text_IO.File_Type;
   N     : Natural := 0;
   Count : Natural;
   A     : Float_Array_Access;
   B     : Float_Array_Access;
   C     : Float_Array_Access;
   Trace : Long_Float := 0.0;
   Sum   : Long_Float := 0.0;
   Mid   : Natural;
begin
   if Ada.Command_Line.Argument_Count < 1 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <input_file>");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Ada.Text_IO.Open (File, Ada.Text_IO.In_File, Ada.Command_Line.Argument (1));
   Ada.Integer_Text_IO.Get (File, N);
   if N = 0 then
      Ada.Text_IO.Close (File);
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Invalid matrix size");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Count := N * N;
   A := new Float_Array'(0 .. Count - 1 => 0.0);
   B := new Float_Array'(0 .. Count - 1 => 0.0);
   C := new Float_Array'(0 .. Count - 1 => 0.0);

   for I in 0 .. Count - 1 loop
      Ada.Long_Float_Text_IO.Get (File, A (I));
   end loop;
   for I in 0 .. Count - 1 loop
      Ada.Long_Float_Text_IO.Get (File, B (I));
   end loop;
   Ada.Text_IO.Close (File);

   for I in 0 .. N - 1 loop
      declare
         I_Row : constant Natural := I * N;
      begin
         for K in 0 .. N - 1 loop
            declare
               Aik   : constant Long_Float := A (I_Row + K);
               K_Row : constant Natural := K * N;
            begin
               for J in 0 .. N - 1 loop
                  C (I_Row + J) := C (I_Row + J) + Aik * B (K_Row + J);
               end loop;
            end;
         end loop;
      end;
   end loop;

   for I in 0 .. N - 1 loop
      Trace := Trace + C (I * N + I);
   end loop;
   for I in 0 .. Count - 1 loop
      Sum := Sum + C (I);
   end loop;

   Mid := N / 2;
   Ada.Text_IO.Put_Line ("size " & Img (N));
   Ada.Text_IO.Put_Line ("trace " & Format_Fixed (Trace));
   Ada.Text_IO.Put_Line ("sum " & Format_Fixed (Sum));
   Ada.Text_IO.Put_Line
     ("corners " & Format_Fixed (C (0)) & " " &
      Format_Fixed (C (Mid * N + Mid)) & " " &
      Format_Fixed (C (Count - 1)));

   Free (A);
   Free (B);
   Free (C);
end Main;
