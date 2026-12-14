with Ada.Text_IO;

procedure Membership_Tests is
   function Is_Allowed_Role (Role : String) return Boolean is
   begin
      return Role in "admin" | "editor" | "viewer";
   end Is_Allowed_Role;
begin
   Ada.Text_IO.Put_Line (Boolean'Image (Is_Allowed_Role ("editor")));
   Ada.Text_IO.Put_Line (Boolean'Image (Is_Allowed_Role ("guest")));
end Membership_Tests;
