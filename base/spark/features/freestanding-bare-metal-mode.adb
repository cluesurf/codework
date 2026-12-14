-- Compile freestanding with GNAT light/ZFP bare-metal runtime (zero OS/libc):
--   gprbuild --RTS=light -P firmware.gpr
pragma Restrictions (No_Implicit_Heap_Allocations, No_Secondary_Stack);

with Interfaces;
use type Interfaces.Unsigned_32;

procedure Freestanding_Bare_Metal_Mode with SPARK_Mode => On is
   function Add_MMIO
     (A, B : Interfaces.Unsigned_32) return Interfaces.Unsigned_32
   with
      Export,
      Convention    => C,
      External_Name => "add_mmio";

   function Add_MMIO
     (A, B : Interfaces.Unsigned_32) return Interfaces.Unsigned_32 is
   begin
      return A + B;
   end Add_MMIO;
begin
   pragma Assert (Add_MMIO (19, 23) = 42);
end Freestanding_Bare_Metal_Mode;
