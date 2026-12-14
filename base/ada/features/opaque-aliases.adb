with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Opaque_Aliases is
   package Auth is
      type Token is private;
      function Issue_Token (Raw : String) return Token;
      function Token_Prefix (Item : Token) return String;
   private
      type Token is record
         Value : Ada.Strings.Unbounded.Unbounded_String;
      end record;
   end Auth;

   package body Auth is
      function Issue_Token (Raw : String) return Token is
      begin
         return (Value => Ada.Strings.Unbounded.To_Unbounded_String (Raw));
      end Issue_Token;

      function Token_Prefix (Item : Token) return String is
         Text : constant String := Ada.Strings.Unbounded.To_String (Item.Value);
      begin
         return Text (Text'First .. Text'First + 2);
      end Token_Prefix;
   end Auth;

   Issued : constant Auth.Token := Auth.Issue_Token ("abc123");
begin
   -- Auth.Token_Prefix ("abc123") is a compile-time error outside Auth.
   Ada.Text_IO.Put_Line (Auth.Token_Prefix (Issued));
end Opaque_Aliases;
