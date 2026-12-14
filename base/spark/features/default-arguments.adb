procedure Default_Arguments with SPARK_Mode => On is
   function Greet
     (Name        : String;
      Punctuation : String := "!") return String is
      ("Hello, " & Name & Punctuation);
begin
   pragma Assert (Greet ("Ada") = "Hello, Ada!");
   pragma Assert (Greet ("Ada", "?") = "Hello, Ada?");
end Default_Arguments;
