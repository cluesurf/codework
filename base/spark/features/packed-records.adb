with Interfaces;
use type Interfaces.Unsigned_32;

procedure Packed_Records with SPARK_Mode => On is
   type Header is record
      Tag : Interfaces.Unsigned_8;
      Id  : Interfaces.Unsigned_32;
   end record;

   type Packed_Header is record
      Tag : Interfaces.Unsigned_8;
      Id  : Interfaces.Unsigned_32;
   end record with
      Pack,
      Size => 40;

   for Packed_Header use record
      Tag at 0 range 0 .. 7;
      Id  at 1 range 0 .. 31;
   end record;

   Padded : constant Header := (Tag => 1, Id => 42);
   Packed : constant Packed_Header := (Tag => 1, Id => 42);
begin
   pragma Assert (Header'Size / 8 = 8);
   pragma Assert (Packed_Header'Size / 8 = 5);
   pragma Assert (Padded.Id = Packed.Id);
end Packed_Records;
