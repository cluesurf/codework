// Interface contract and concrete inheriting specialization
[Exposed=(Window, Worker)]
interface Greeter {
  DOMString greet(DOMString name);
};

[Exposed=(Window, Worker)]
interface FriendlyGreeter : Greeter {
  constructor();
};
