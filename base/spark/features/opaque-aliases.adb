procedure Opaque_Aliases with SPARK_Mode => On is
   package Auth is
      type Token is private;
      function Issue_Token (Raw : String) return Token with
         Pre => Raw'Length = 6;
      function Token_Prefix (T : Token) return String;
   private
      type Token is new String (1 .. 6);
   end Auth;

   package body Auth is
      function Issue_Token (Raw : String) return Token is (Token (Raw));
      function Token_Prefix (T : Token) return String is (String (T) (1 .. 3));
   end Auth;

   Issued : constant Auth.Token := Auth.Issue_Token ("abc123");
begin
   pragma Assert (Auth.Token_Prefix (Issued) = "abc");
   -- Auth.Token_Prefix ("abc123") is rejected because Token is private.
end Opaque_Aliases;
