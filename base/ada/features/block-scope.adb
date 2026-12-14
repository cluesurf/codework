with Ada.Text_IO;

procedure Block_Scope is
   type Scope_Pair is record
      Inner_Value : Integer;
      Outer_Value : Integer;
   end record;

   function Block_Scope_Demo return Scope_Pair is
      Total       : Integer := 10;
      Inner_Total : Integer := 0;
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
   Ada.Text_IO.Put_Line
     (Integer'Image (Result.Inner_Value) & "," & Integer'Image (Result.Outer_Value));
end Block_Scope;
