// Trailing '?' explicitly marks a return or parameter type as nullable
[Exposed=(Window, Worker)]
interface NickRegistry {
  DOMString? findNick(unsigned long id);
  unsigned long nickLength(unsigned long id);
};
