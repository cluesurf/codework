with Ada.Strings.Bounded;

procedure Record_Update with SPARK_Mode => On is
   package Short_Strings is new
     Ada.Strings.Bounded.Generic_Bounded_Length (Max => 8);

   type Profile is record
      Name   : Short_Strings.Bounded_String;
      Role   : Short_Strings.Bounded_String;
      Active : Boolean;
   end record;

   Original : constant Profile :=
     (Name   => Short_Strings.To_Bounded_String ("Ada"),
      Role   => Short_Strings.To_Bounded_String ("member"),
      Active => True);

   Promoted : constant Profile :=
     (Original with delta Role => Short_Strings.To_Bounded_String ("admin"));
begin
   pragma Assert (Short_Strings.To_String (Promoted.Name) = "Ada");
   pragma Assert (Short_Strings.To_String (Promoted.Role) = "admin");
   pragma Assert (Promoted.Active);
   pragma Assert (Short_Strings.To_String (Original.Role) = "member");
end Record_Update;
