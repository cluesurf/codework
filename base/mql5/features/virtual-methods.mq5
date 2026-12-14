class Animal {
public:
   virtual string Sound() const { return "..."; }
};
class Dog : public Animal {
public:
   virtual string Sound() const override { return "woof"; }
};
class Cat : public Animal {
public:
   virtual string Sound() const override { return "meow"; }
};

void OnStart() {
   Animal *pets[2];
   pets[0] = new Dog();
   pets[1] = new Cat();
   for (int i = 0; i < 2; i++) {
      Print(pets[i].Sound());
      delete pets[i];
   }
}
