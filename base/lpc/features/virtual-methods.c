// Base /std/animal defines: string sound() { return "..."; }
// Subclasses /obj/dog and /obj/cat inherit "/std/animal" and override sound()
string *collect_sounds() {
  object *animals = ({ new("/obj/dog"), new("/obj/cat") });
  string *sounds = ({});
  foreach (object animal in animals) {
    sounds += ({ animal->sound() });
  }
  return sounds;
}
