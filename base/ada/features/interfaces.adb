with Ada.Text_IO;

procedure Interfaces_Demo is
   package Greetings is
      type Greeter is interface;
      function Greet (Self : Greeter; Name : String) return String is abstract;

      type Friendly_Greeter is new Greeter with null record;
      overriding function Greet
        (Self : Friendly_Greeter;
         Name : String) return String;
   end Greetings;

   package body Greetings is
      overriding function Greet
        (Self : Friendly_Greeter;
         Name : String) return String
      is
         pragma Unreferenced (Self);
      begin
         return "Hello, " & Name & "!";
      end Greet;
   end Greetings;

   procedure Say_Hello (Target : Greetings.Greeter'Class) is
   begin
      Ada.Text_IO.Put_Line (Target.Greet ("Ada"));
   end Say_Hello;

   Friendly : constant Greetings.Friendly_Greeter := (null record);
begin
   Say_Hello (Friendly);
end Interfaces_Demo;
