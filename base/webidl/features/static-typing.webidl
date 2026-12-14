// Every operation parameter and return type is statically declared
[Exposed=(Window, Worker)]
interface OrderCalculator {
  unsigned long lineTotal(unsigned long unitPrice, unsigned long quantity);
};
