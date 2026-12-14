-- Compile freestanding with zero OS or libc runtime (GNAT ZFP):
-- gcc -c -O2 -gnatp -ffreestanding freestanding_bare_metal_mode.adb
pragma Restrictions
  (No_Implicit_Heap_Allocations,
   No_Exception_Handlers,
   No_Tasking);

with Interfaces;

package Bare_Metal is
   function Add_Mmio (A, B : Interfaces.Unsigned_32) return Interfaces.Unsigned_32
     with Export,
          Convention    => C,
          External_Name => "add_mmio";
end Bare_Metal;

package body Bare_Metal is
   use type Interfaces.Unsigned_32;

   function Add_Mmio (A, B : Interfaces.Unsigned_32) return Interfaces.Unsigned_32 is
   begin
      return A + B;
   end Add_Mmio;
end Bare_Metal;
