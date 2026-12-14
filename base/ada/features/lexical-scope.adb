with Ada.Text_IO;

procedure Lexical_Scope is
   Base : constant Integer := 10;

   function Add_Base (X : Integer) return Integer is
   begin
      return X + Base;
   end Add_Base;

   function Call_With_Local_Base return Integer is
      Base : constant Integer := 100;
      pragma Unreferenced (Base);
   begin
      return Add_Base (5);
   end Call_With_Local_Base;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Call_With_Local_Base));
end Lexical_Scope;
