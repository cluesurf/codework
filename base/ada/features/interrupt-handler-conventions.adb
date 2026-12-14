with Ada.Interrupts.Names;
with Interfaces;
with System;

package Timer_Driver is
   Tick_Count : Interfaces.Unsigned_32 := 0
     with Volatile;

   protected Timer_Interrupt
     with Interrupt_Priority => System.Interrupt_Priority'First
   is
      procedure Handle
        with Attach_Handler => Ada.Interrupts.Names.SIGALRM;
   end Timer_Interrupt;
end Timer_Driver;

package body Timer_Driver is
   use type Interfaces.Unsigned_32;

   protected body Timer_Interrupt is
      procedure Handle is
      begin
         Tick_Count := Tick_Count + 1;
      end Handle;
   end Timer_Interrupt;
end Timer_Driver;
