// Compile with: quanta-cli build hello.qs -> QVM bytecode container
// Execute with: quanta-cli emit hello.qs
contract Hello {
  state {
    message: string;
  }

  genesis {
    message = "Hello, Ada!";
  }

  entry greet()
    reads(message)
  {
    emit Greeted(message);
  }

  event Greeted(message: string);
}
