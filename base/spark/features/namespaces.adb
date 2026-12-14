with Ada.Characters.Latin_1;

procedure Namespaces with SPARK_Mode => On is
   package CSV is
      function Format (First, Second : String) return String is
         (First & "," & Second);
   end CSV;

   package TSV is
      function Format (First, Second : String) return String is
         (First & Ada.Characters.Latin_1.HT & Second);
   end TSV;
begin
   pragma Assert (CSV.Format ("a", "b") = "a,b");
   pragma Assert (TSV.Format ("a", "b") = "a" & Ada.Characters.Latin_1.HT & "b");
end Namespaces;
