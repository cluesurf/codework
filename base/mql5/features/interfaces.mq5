interface Greeter {
   string Greet(string name);
};

class FriendlyGreeter : public Greeter {
public:
   virtual string Greet(string name) override {
      return "Hello, " + name + "!";
   }
};

void OnStart() {
   Greeter *greeter = new FriendlyGreeter();
   Print(greeter.Greet("Ada"));
   delete greeter;
}
