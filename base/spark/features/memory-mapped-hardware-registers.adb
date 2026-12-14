with Ada.Unchecked_Conversion;
with Interfaces;
with System;
with System.Storage_Elements;
use type Interfaces.Unsigned_32;

procedure Memory_Mapped_Hardware_Registers with SPARK_Mode => On is
   type Bit is mod 2 ** 1;
   type Divider_7 is mod 2 ** 7;
   type Reserved_24 is mod 2 ** 24;

   type UART_Control is record
      Enable       : Bit := 0;
      Baud_Divider : Divider_7 := 0;
      Reserved     : Reserved_24 := 0;
   end record with
      Size                 => 32,
      Bit_Order            => System.Low_Order_First,
      Scalar_Storage_Order => System.Low_Order_First;

   for UART_Control use record
      Enable       at 0 range 0 .. 0;
      Baud_Divider at 0 range 1 .. 7;
      Reserved     at 0 range 8 .. 31;
   end record;

   -- Hardware MMIO register overlay declaration at 0x40001000:
   -- Uart_Reg : UART_Control with Volatile_Full_Access, Import,
   --   Address => System.Storage_Elements.To_Address (16#4000_1000#);
   MMIO_Address : constant System.Storage_Elements.Integer_Address := 16#4000_1000#;
   pragma Unreferenced (MMIO_Address);

   function To_Word is new
     Ada.Unchecked_Conversion (UART_Control, Interfaces.Unsigned_32);

   Control : constant UART_Control :=
     (Enable => 1, Baud_Divider => 12, Reserved => 0);
begin
   pragma Assert (To_Word (Control) = 16#19#);
end Memory_Mapped_Hardware_Registers;
