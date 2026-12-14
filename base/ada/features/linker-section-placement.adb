-- Inspect section placement with: objdump -h -t linker_section_placement.o
with Interfaces;

package Boot_Header is
   Boot_Magic : constant Interfaces.Unsigned_32 := 16#CAFE_BABE#
     with Export,
          Convention     => C,
          External_Name  => "BOOT_MAGIC",
          Linker_Section => ".boot_header";
end Boot_Header;
