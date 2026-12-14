with Ada.Text_IO;
with Ada.Unchecked_Conversion;
with Interfaces;
with System.Storage_Elements;

procedure Memory_Mapped_Hardware_Registers is
   type Enable_Bit is mod 2 ** 1;
   type Baud_Field is mod 2 ** 7;
   type Reserved_Field is mod 2 ** 24;

   type Uart_Control is record
      Enable       : Enable_Bit     := 0;
      Baud_Divider : Baud_Field     := 0;
      Reserved     : Reserved_Field := 0;
   end record
     with Size => 32, Volatile_Full_Access;

   for Uart_Control use record
      Enable       at 0 range 0 .. 0;
      Baud_Divider at 0 range 1 .. 7;
      Reserved     at 0 range 8 .. 31;
   end record;

   function To_Word is new Ada.Unchecked_Conversion (Uart_Control, Interfaces.Unsigned_32);

   -- Bare-metal MMIO overlay at 0x40001000:
   Uart_Reg : Uart_Control
     with Address => System.Storage_Elements.To_Address (16#4000_1000#),
          Import,
          Volatile_Full_Access;
   pragma Unreferenced (Uart_Reg);

   Sample : constant Uart_Control := (Enable => 1, Baud_Divider => 12, Reserved => 0);
begin
   Ada.Text_IO.Put_Line (Interfaces.Unsigned_32'Image (To_Word (Sample)));
end Memory_Mapped_Hardware_Registers;
