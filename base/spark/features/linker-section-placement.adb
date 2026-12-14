with Interfaces;
use type Interfaces.Unsigned_32;

procedure Linker_Section_Placement with SPARK_Mode => On is
   -- Places BOOT_MAGIC in the .boot_header output section instead of .rodata.
   Boot_Magic : constant Interfaces.Unsigned_32 := 16#CAFE_BABE# with
      Export,
      Convention     => C,
      External_Name  => "BOOT_MAGIC",
      Linker_Section => ".boot_header";
begin
   pragma Assert (Boot_Magic = 16#CAFE_BABE#);
end Linker_Section_Placement;
