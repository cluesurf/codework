with Ada.Containers.Indefinite_Vectors;
with Ada.Text_IO;

procedure Virtual_Methods is
   package Animals is
      type Animal is tagged null record;
      function Sound (Self : Animal) return String is ("silent");

      type Dog is new Animal with null record;
      overriding function Sound (Self : Dog) return String is ("woof");

      type Cat is new Animal with null record;
      overriding function Sound (Self : Cat) return String is ("meow");
   end Animals;

   use type Animals.Animal'Class;
   package Animal_Vectors is new Ada.Containers.Indefinite_Vectors
     (Index_Type   => Positive,
      Element_Type => Animals.Animal'Class);

   Pets : Animal_Vectors.Vector;
begin
   Pets.Append (Animals.Dog'(null record));
   Pets.Append (Animals.Cat'(null record));
   for Pet of Pets loop
      Ada.Text_IO.Put_Line (Pet.Sound);
   end loop;
end Virtual_Methods;
