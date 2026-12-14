// Asynchronous WebIDL operations return a Promise<T>
[Exposed=(Window, Worker)]
interface GreetingClient {
  Promise<DOMString> fetchGreeting(DOMString name);
};
