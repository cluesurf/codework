// quanta-cli build hello.qs strips timestamps and build paths so
// separate directories emit identical QVM bytecode and SHA-256 digests.
contract Hello {
  entry run() {
    emit HelloPrinted("Hello, Ada!");
  }

  event HelloPrinted(message: string);
}
