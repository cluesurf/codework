procedure Nominal_Compatibility with SPARK_Mode => On is
   type Account is record
      Id : Positive;
   end record;

   type Customer is record
      Id : Positive;
   end record;

   function Close_Account (Target : Account) return String is
      Raw : constant String := Positive'Image (Target.Id);
   begin
      return "closed-" & Raw (Raw'First + 1 .. Raw'Last);
   end Close_Account;

   Acc  : constant Account := (Id => 1);
   Cust : constant Customer := (Id => 1);
   pragma Unreferenced (Cust);
begin
   pragma Assert (Close_Account (Acc) = "closed-1");
   -- Close_Account (Cust) is rejected at compile time by nominal typing.
end Nominal_Compatibility;
