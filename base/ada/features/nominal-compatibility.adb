with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;

procedure Nominal_Compatibility is
   type Account is record
      Id : Integer;
   end record;

   type Customer is record
      Id : Integer;
   end record;

   function Close_Account (Target : Account) return String is
   begin
      return "closed-" &
        Ada.Strings.Fixed.Trim (Integer'Image (Target.Id), Ada.Strings.Left);
   end Close_Account;

   Acc  : constant Account := (Id => 1);
   Cust : constant Customer := (Id => 1);
   pragma Unreferenced (Cust);
begin
   -- Close_Account (Cust) is rejected at compile time despite identical fields.
   Ada.Text_IO.Put_Line (Close_Account (Acc));
end Nominal_Compatibility;
