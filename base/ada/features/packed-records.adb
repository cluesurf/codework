with Ada.Text_IO;
with Interfaces;

procedure Packed_Records is
   type Header is record
      Tag : Interfaces.Unsigned_8;
      Id  : Interfaces.Unsigned_32;
   end record;

   type Packed_Header is record
      Tag : Interfaces.Unsigned_8;
      Id  : Interfaces.Unsigned_32;
   end record
     with Pack, Alignment => 1, Size => 40;
begin
   Ada.Text_IO.Put_Line ("Header bytes:" & Integer'Image (Header'Size / 8));
   Ada.Text_IO.Put_Line
     ("Packed_Header bytes:" & Integer'Image (Packed_Header'Size / 8));
end Packed_Records;
