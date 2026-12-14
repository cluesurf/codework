with Ada.Text_IO;

procedure Immutable_Bindings is
   Port      : constant Integer := 8080;
   Next_Port : constant Integer := Port + 1;
begin
   -- Port := 9090;  -- compile-time error: assignment to constant object
   Ada.Text_IO.Put_Line (Integer'Image (Next_Port));
end Immutable_Bindings;
