with Ada.Text_IO;
with Ada.Unchecked_Conversion;
with Interfaces;
with System;

procedure Endianness_Aware_Types is
   type Byte_Pair is array (0 .. 1) of Interfaces.Unsigned_8
     with Size => 16;

   type Network_Header is record
      Port : Interfaces.Unsigned_16;
   end record
     with Bit_Order            => System.High_Order_First,
          Scalar_Storage_Order => System.High_Order_First,
          Size                 => 16;

   for Network_Header use record
      Port at 0 range 0 .. 15;
   end record;

   function To_Bytes is new Ada.Unchecked_Conversion (Network_Header, Byte_Pair);

   Header : constant Network_Header := (Port => 16#1F90#);
   Raw    : constant Byte_Pair := To_Bytes (Header);
begin
   Ada.Text_IO.Put_Line
     ("bytes=" & Interfaces.Unsigned_8'Image (Raw (0)) &
      "," & Interfaces.Unsigned_8'Image (Raw (1)) &
      " port=" & Interfaces.Unsigned_16'Image (Header.Port));
end Endianness_Aware_Types;
