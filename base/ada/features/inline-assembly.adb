with Ada.Text_IO;
with Interfaces;
with System.Machine_Code;

procedure Inline_Assembly is
   use Interfaces;
   use System.Machine_Code;

   function Add_Asm (A, B : Unsigned_64) return Unsigned_64 is
      Result : Unsigned_64 := A;
   begin
      Asm
        (Template => "addq %1, %0",
         Outputs  => Unsigned_64'Asm_Output ("+r", Result),
         Inputs   => Unsigned_64'Asm_Input ("r", B));
      return Result;
   end Add_Asm;
begin
   Ada.Text_IO.Put_Line (Unsigned_64'Image (Add_Asm (19, 23)));
end Inline_Assembly;
