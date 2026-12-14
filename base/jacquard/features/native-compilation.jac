-- Compile directly to a standalone native binary via C backend: jac build hello.jac
main : () ->{Console} Unit
main() = console.println("Hello, Ada!")
