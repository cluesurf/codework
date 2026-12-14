// WebIDL definitions compile into TypeScript declarations, C++, or Rust bindings
[Exposed=(Window, Worker)]
interface GreetingService {
  DOMString greet(DOMString name);
};
