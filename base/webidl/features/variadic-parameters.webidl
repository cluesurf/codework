// Variadic trailing parameter packs any number of long arguments
[Exposed=(Window, Worker)]
interface Calculator {
  long sumAll(long... values);
};
