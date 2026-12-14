procedure Records with SPARK_Mode => On is
   type Book is record
      Title : String (1 .. 4);
      Pages : Positive;
   end record;

   function Summary (Item : Book) return String is
      Raw : constant String := Positive'Image (Item.Pages);
   begin
      return Item.Title & " (" & Raw (Raw'First + 1 .. Raw'Last) & " pages)";
   end Summary;

   Classic : constant Book := (Title => "SICP", Pages => 657);
begin
   pragma Assert (Summary (Classic) = "SICP (657 pages)");
end Records;
