with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Records is
   use Ada.Strings.Unbounded;

   type Book is record
      Title : Unbounded_String;
      Pages : Positive;
   end record;

   function Summary (Item : Book) return String is
      Page_Img : constant String :=
        Ada.Strings.Fixed.Trim (Positive'Image (Item.Pages), Ada.Strings.Left);
   begin
      return To_String (Item.Title) & " (" & Page_Img & " pages)";
   end Summary;

   Classic : constant Book :=
     (Title => To_Unbounded_String ("SICP"), Pages => 657);
begin
   Ada.Text_IO.Put_Line (Summary (Classic));
end Records;
