procedure Lexical_Scope with SPARK_Mode => On is
   Base : constant Integer := 10;

   function Add_Base (X : Integer) return Integer is (X + Base) with
      Pre => X <= Integer'Last - Base;

   function Call_From_Shadowed_Scope return Integer is
      Base : constant Integer := 100;
      pragma Unreferenced (Base);
   begin
      return Add_Base (5);
   end Call_From_Shadowed_Scope;
begin
   pragma Assert (Call_From_Shadowed_Scope = 15);
end Lexical_Scope;
