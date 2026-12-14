pragma Assertion_Policy (Check);

with Ada.Text_IO;

procedure Old_Values is
   type Counter_Record is record
      Value : Integer := 0;
   end record;

   procedure Bump (Counter : in out Counter_Record; Delta_Amount : Integer)
     with Post => Counter.Value = Counter.Value'Old + Delta_Amount;

   procedure Bump (Counter : in out Counter_Record; Delta_Amount : Integer) is
   begin
      Counter.Value := Counter.Value + Delta_Amount;
   end Bump;

   Counter : Counter_Record := (Value => 10);
begin
   Bump (Counter, 3);
   Ada.Text_IO.Put_Line (Integer'Image (Counter.Value));
end Old_Values;
