// Exact platform-independent integer widths: 1, 2, and 8 bytes
[Exposed=(Window, Worker)]
interface FixedWidths {
  readonly attribute byte small;
  readonly attribute unsigned short port;
  readonly attribute long long counter;
};
