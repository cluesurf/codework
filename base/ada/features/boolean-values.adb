with Ada.Text_IO;

procedure Boolean_Values is
   Is_Ready  : constant Boolean := True;
   Has_Error : constant Boolean := False;
   Can_Run   : constant Boolean := Is_Ready and not Has_Error;
   Failed    : constant Boolean := (not Is_Ready) or Has_Error;
   Compare   : constant Boolean := False or (3 > 5);
begin
   -- `if 1 then` is a compile-time error: Boolean is distinct from Integer.
   Ada.Text_IO.Put_Line (Boolean'Image (Can_Run));
   Ada.Text_IO.Put_Line (Boolean'Image (Failed));
   Ada.Text_IO.Put_Line (Boolean'Image (Compare));
end Boolean_Values;
