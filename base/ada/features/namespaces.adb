with Ada.Characters.Latin_1;
with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Namespaces is
   use Ada.Strings.Unbounded;

   type Field_Array is array (Positive range <>) of Unbounded_String;

   package Csv is
      function Format (Fields : Field_Array) return String;
   end Csv;

   package body Csv is
      function Format (Fields : Field_Array) return String is
      begin
         return To_String (Fields (Fields'First)) & "," & To_String (Fields (Fields'Last));
      end Format;
   end Csv;

   package Tsv is
      function Format (Fields : Field_Array) return String;
   end Tsv;

   package body Tsv is
      function Format (Fields : Field_Array) return String is
      begin
         return To_String (Fields (Fields'First)) &
           Ada.Characters.Latin_1.HT & To_String (Fields (Fields'Last));
      end Format;
   end Tsv;

   Row : constant Field_Array :=
     (To_Unbounded_String ("a"), To_Unbounded_String ("b"));
begin
   Ada.Text_IO.Put_Line (Csv.Format (Row));
   Ada.Text_IO.Put_Line (Tsv.Format (Row));
end Namespaces;
