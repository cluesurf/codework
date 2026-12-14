procedure Membership_Tests with SPARK_Mode => On is
   function Is_Allowed_Role (Role : String) return Boolean is
      (Role in "admin" | "editor" | "viewer");
begin
   pragma Assert (Is_Allowed_Role ("editor"));
   pragma Assert (not Is_Allowed_Role ("guest"));
end Membership_Tests;
