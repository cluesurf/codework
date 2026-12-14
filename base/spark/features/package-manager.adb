-- Alire ecosystem package manager manifest (alire.toml):
--   name = "hello_demo"
--   version = "0.1.0"
--   executables = ["hello_demo"]
-- Build and verify: `alr build` and `alr exec -- gnatprove -P hello_demo.gpr`
with Ada.Text_IO;

procedure Hello_Demo with SPARK_Mode => On is
begin
   Ada.Text_IO.Put_Line ("Hello, Ada!");
end Hello_Demo;
