with Ada.Unchecked_Conversion;
with Interfaces;
with System;
use type Interfaces.Unsigned_8;
use type Interfaces.Unsigned_16;

procedure Endianness_Aware_Types with SPARK_Mode => On is
   type Network_Header is record
      Port : Interfaces.Unsigned_16 := 16#1F90#;
   end record with
      Size                 => 16,
      Bit_Order            => System.High_Order_First,
      Scalar_Storage_Order => System.High_Order_First;

   for Network_Header use record
      Port at 0 range 0 .. 15;
   end record;

   type Byte_Pair is array (0 .. 1) of Interfaces.Unsigned_8 with Size => 16;

   function To_Bytes is new Ada.Unchecked_Conversion (Network_Header, Byte_Pair);

   Header : constant Network_Header := (Port => 8080);
   Raw    : constant Byte_Pair := To_Bytes (Header);
begin
   pragma Assert (Raw (0) = 16#1F# and then Raw (1) = 16#90#);
   pragma Assert (Header.Port = 8080);
end Endianness_Aware_Types;
