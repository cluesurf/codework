procedure Overload_Resolution with SPARK_Mode => On is
   function Int_Text (Value : Integer) return String is
      Raw : constant String := Integer'Image (Value);
   begin
      return (if Value >= 0 then Raw (Raw'First + 1 .. Raw'Last) else Raw);
   end Int_Text;

   function Describe (Value : Integer) return String is
      ("int: " & Int_Text (Value));

   function Describe (Value : String) return String is
      ("text: " & Value);

   function Describe (First, Second : Integer) return String is
      ("pair: " & Int_Text (First + Second))
   with
      Pre => First in -10_000 .. 10_000 and then Second in -10_000 .. 10_000;
begin
   pragma Assert (Describe (42) = "int: 42");
   pragma Assert (Describe ("hi") = "text: hi");
   pragma Assert (Describe (3, 4) = "pair: 7");
end Overload_Resolution;
