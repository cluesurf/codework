procedure Checked_Contract_Failure_Trapping with SPARK_Mode => On is
   type Three_Items is array (0 .. 2) of Integer;

   function Read_Element
     (Items : Three_Items;
      Index : Natural) return Integer with
      Pre => Index in Items'Range
   is
   begin
      -- Violating Index in Items'Range triggers a deterministic Assertion_Error
      -- or Constraint_Error trap at runtime and fails static proof in GNATprove.
      return Items (Index);
   end Read_Element;

   Sample : constant Three_Items := (10, 20, 30);
begin
   pragma Assert (Read_Element (Sample, 1) = 20);
end Checked_Contract_Failure_Trapping;
