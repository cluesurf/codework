procedure Virtual_Methods with SPARK_Mode => On is
   package Animals is
      type Animal is tagged null record;
      function Sound (Self : Animal) return String is ("...");

      type Dog is new Animal with null record;
      overriding function Sound (Self : Dog) return String is ("woof");

      type Cat is new Animal with null record;
      overriding function Sound (Self : Cat) return String is ("meow");
   end Animals;

   type Animal_Ref is not null access constant Animals.Animal'Class;
   type Animal_List is array (1 .. 2) of Animal_Ref;

   Rex  : aliased constant Animals.Dog := (null record);
   Milo : aliased constant Animals.Cat := (null record);
   Pets : constant Animal_List := (Rex'Access, Milo'Access);
begin
   pragma Assert (Pets (1).Sound = "woof");
   pragma Assert (Pets (2).Sound = "meow");
end Virtual_Methods;
