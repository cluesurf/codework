with Interfaces;
with System.Storage_Elements;
use type Interfaces.Integer_64;
use type System.Storage_Elements.Integer_Address;

procedure Alignment_Controls with SPARK_Mode => On is
   type Cache_Line_Counter is record
      Count : Interfaces.Integer_64 := 0;
   end record with
      Alignment => 64;

   Counter : Cache_Line_Counter := (Count => 42);
   Addr    : constant System.Storage_Elements.Integer_Address :=
     System.Storage_Elements.To_Integer (Counter'Address);
begin
   pragma Assert (Cache_Line_Counter'Alignment = 64);
   pragma Assert (Addr mod 64 = 0);
   pragma Assert (Counter.Count = 42);
end Alignment_Controls;
