procedure String_Concatenation_Operator with SPARK_Mode => On is
   First     : constant String := "Ada";
   Last      : constant String := "Lovelace";
   Full_Name : constant String := First & " " & Last;
   Version   : constant String := "v" & "2";
begin
   pragma Assert (Full_Name = "Ada Lovelace");
   pragma Assert (Version = "v2");
end String_Concatenation_Operator;
