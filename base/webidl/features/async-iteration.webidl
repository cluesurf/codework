// Built-in async_iterable declaration exposes an async iterator protocol
[Exposed=(Window, Worker)]
interface CounterStream {
  constructor(unsigned long limit);
  async_iterable<unsigned long>;
};
