with Ada.Text_IO;

procedure Bit_Fields is
   type Version_Bits is mod 2 ** 3;
   type Priority_Bits is mod 2 ** 2;
   type Active_Bit is mod 2 ** 1;

   type Packet_Flags is record
      Version  : Version_Bits;
      Priority : Priority_Bits;
      Active   : Active_Bit;
   end record
     with Size => 8;

   for Packet_Flags use record
      Version  at 0 range 0 .. 2;
      Priority at 0 range 3 .. 4;
      Active   at 0 range 5 .. 5;
   end record;

   Flags : constant Packet_Flags := (Version => 5, Priority => 3, Active => 1);
begin
   Ada.Text_IO.Put_Line
     (Version_Bits'Image (Flags.Version) &
      Priority_Bits'Image (Flags.Priority) &
      Active_Bit'Image (Flags.Active) &
      " bytes=" & Integer'Image (Packet_Flags'Size / 8));
end Bit_Fields;
