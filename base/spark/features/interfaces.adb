procedure Interfaces_Demo with SPARK_Mode => On is
   package Greetings is
      type Greeter is interface;

      function Greet (Self : Greeter; Name : String) return String is abstract;

      type Friendly_Greeter is new Greeter with null record;

      overriding function Greet
        (Self : Friendly_Greeter;
         Name : String) return String is ("Hello, " & Name & "!");
   end Greetings;

   function Welcome (G : Greetings.Greeter'Class; Name : String) return String is
      (G.Greet (Name));

   Friendly : constant Greetings.Friendly_Greeter := (null record);
begin
   pragma Assert (Welcome (Friendly, "Ada") = "Hello, Ada!");
end Interfaces_Demo;
