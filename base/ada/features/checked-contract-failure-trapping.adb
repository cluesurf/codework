with Ada.Text_IO;

procedure Checked_Contract_Failure_Trapping is
   type Int_Array is array (Natural range <>) of Integer;

   function Read_Element (Items : Int_Array; Index : Natural) return Integer is
   begin
      return Items (Index);
   end Read_Element;

   Items : constant Int_Array (0 .. 2) := (10, 20, 30);
begin
   Ada.Text_IO.Put_Line (Integer'Image (Read_Element (Items, 1)));
   begin
      Ada.Text_IO.Put_Line (Integer'Image (Read_Element (Items, 5)));
   exception
      when Constraint_Error =>
         Ada.Text_IO.Put_Line ("bounds-check trap");
   end;
end Checked_Contract_Failure_Trapping;
