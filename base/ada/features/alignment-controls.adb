with Ada.Text_IO;
with Interfaces;
with System.Storage_Elements;

procedure Alignment_Controls is
   use type System.Storage_Elements.Integer_Address;

   type Cache_Line_Counter is record
      Count : Interfaces.Integer_64 := 0;
   end record
     with Alignment => 64;

   Counter : Cache_Line_Counter;
   Offset  : constant System.Storage_Elements.Integer_Address :=
     System.Storage_Elements.To_Integer (Counter'Address) mod 64;
begin
   Ada.Text_IO.Put_Line
     ("align=" & Integer'Image (Cache_Line_Counter'Alignment) &
      " mod64=" & System.Storage_Elements.Integer_Address'Image (Offset));
end Alignment_Controls;
