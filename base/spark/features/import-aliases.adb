procedure Import_Aliases with SPARK_Mode => On is
   package JSON_Parser is
      function Parse (Input : String) return String is
         (if Input = "{}" then "json_ok" else "json_err");
   end JSON_Parser;

   package TOML_Parser is
      function Parse (Input : String) return String is
         (if Input = "a = 1" then "toml_ok" else "toml_err");
   end TOML_Parser;

   function Parse_JSON (Input : String) return String renames JSON_Parser.Parse;
   function Parse_TOML (Input : String) return String renames TOML_Parser.Parse;
begin
   pragma Assert (Parse_JSON ("{}") = "json_ok");
   pragma Assert (Parse_TOML ("a = 1") = "toml_ok");
end Import_Aliases;
