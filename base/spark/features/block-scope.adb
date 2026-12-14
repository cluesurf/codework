procedure Block_Scope with SPARK_Mode => On is
   type Scope_Pair is record
      Inner_Value : Integer;
      Outer_Value : Integer;
   end record;

   function Block_Scope_Demo return Scope_Pair is
      Total       : constant Integer := 10;
      Inner_Total : Integer;
   begin
      declare
         Total : constant Integer := 25;
      begin
         Inner_Total := Total;
      end;
      return (Inner_Value => Inner_Total, Outer_Value => Total);
   end Block_Scope_Demo;

   Result : constant Scope_Pair := Block_Scope_Demo;
begin
   pragma Assert (Result.Inner_Value = 25 and then Result.Outer_Value = 10);
end Block_Scope;
