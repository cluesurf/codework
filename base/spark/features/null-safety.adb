procedure Null_Safety with SPARK_Mode => On is
   type Optional_City (Present : Boolean := False) is record
      case Present is
         when True  => Name : String (1 .. 8);
         when False => null;
      end case;
   end record;

   function Find_City (Code : String) return Optional_City is
   begin
      if Code = "BKY" then
         return (Present => True, Name => "Berkeley");
      else
         return (Present => False);
      end if;
   end Find_City;

   function City_Or_Unknown (Code : String) return String is
      Found : constant Optional_City := Find_City (Code);
   begin
      return (if Found.Present then Found.Name else "unknown");
   end City_Or_Unknown;
begin
   pragma Assert (City_Or_Unknown ("BKY") = "Berkeley");
   pragma Assert (City_Or_Unknown ("ZZZ") = "unknown");
end Null_Safety;
