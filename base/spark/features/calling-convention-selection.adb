with Interfaces.C;
use type Interfaces.C.int;

procedure Calling_Convention_Selection with SPARK_Mode => On is
   package C_ABI is
      function Add_Integers
        (Left, Right : Interfaces.C.int) return Interfaces.C.int
      with
         Export,
         Convention    => C,
         External_Name => "add_integers",
         Pre           => Left in -10_000 .. 10_000
                          and then Right in -10_000 .. 10_000;
   end C_ABI;

   package body C_ABI is
      function Add_Integers
        (Left, Right : Interfaces.C.int) return Interfaces.C.int is
      begin
         return Left + Right;
      end Add_Integers;
   end C_ABI;

   type Binary_C_Fn is access function
     (Left, Right : Interfaces.C.int) return Interfaces.C.int
   with
      Convention => C;

   function Invoke_C
     (Fn   : not null Binary_C_Fn;
      A, B : Interfaces.C.int) return Interfaces.C.int is (Fn (A, B));
begin
   pragma Assert (Invoke_C (C_ABI.Add_Integers'Access, 19, 23) = 42);
end Calling_Convention_Selection;
