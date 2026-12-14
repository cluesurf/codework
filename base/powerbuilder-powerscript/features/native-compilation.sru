// Compiled to a standalone native machine-code executable with: pbc220 /m /o hello.exe hello.pbt
global type n_hello_native from nonvisualobject
end type

public subroutine of_main ();
MessageBox("Greeting", "Hello, Ada!")
end subroutine
