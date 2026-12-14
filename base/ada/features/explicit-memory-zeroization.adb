with Ada.Text_IO;
with Interfaces;

procedure Explicit_Memory_Zeroization is
   use type Interfaces.Unsigned_8;

   type Key_Buffer is array (0 .. 31) of Interfaces.Unsigned_8
     with Volatile_Components;

   procedure Explicit_Zeroize (Buffer : in out Key_Buffer) is
   begin
      for Index in Buffer'Range loop
         Buffer (Index) := 0;
      end loop;
   end Explicit_Zeroize;

   Key_Buf : Key_Buffer;
   Tag     : Interfaces.Unsigned_8 := 0;
   Sum     : Natural := 0;
begin
   for Index in Key_Buf'Range loop
      Key_Buf (Index) := Interfaces.Unsigned_8 (Index + 1);
      Tag := Tag xor Key_Buf (Index);
   end loop;
   Explicit_Zeroize (Key_Buf);
   for Byte of Key_Buf loop
      Sum := Sum + Natural (Byte);
   end loop;
   Ada.Text_IO.Put_Line
     ("tag=" & Interfaces.Unsigned_8'Image (Tag) & " remaining=" & Natural'Image (Sum));
end Explicit_Memory_Zeroization;
