-- alire.toml (Alire package manager manifest):
-- name = "hello-demo"
-- description = "Minimal Alire package demo"
-- version = "0.1.0"
-- executables = ["hello_demo"]
--
-- Build and run: alr build; alr run
with Ada.Text_IO;

procedure Hello_Demo is
begin
   Ada.Text_IO.Put_Line ("hello-demo");
end Hello_Demo;
