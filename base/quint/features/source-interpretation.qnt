module hello {
  pure val greeting: str = "Hello, Ada!"

  action init = true
  action step = true

  // Execute directly from source without emitting build artifacts:
  // quint test source-interpretation.qnt
  run helloTest = assert(greeting == "Hello, Ada!")
}
