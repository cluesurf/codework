with Interfaces;

procedure Layout_Compatibility with SPARK_Mode => On is
   type Packet_Header is record
      Tag    : Interfaces.Unsigned_8;
      Flags  : Interfaces.Unsigned_8;
      Length : Interfaces.Unsigned_16;
   end record with
      Convention => C;

   Header : constant Packet_Header := (Tag => 1, Flags => 2, Length => 64);
begin
   pragma Assert (Packet_Header'Size / 8 = 4);
   pragma Assert (Header.Tag'Position = 0);
   pragma Assert (Header.Flags'Position = 1);
   pragma Assert (Header.Length'Position = 2);
end Layout_Compatibility;
