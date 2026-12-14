with Ada.Text_IO;

procedure Requeue_Demo is
   protected Gate is
      entry Request (X : in out Integer);
      procedure Unlock;
   private
      entry Wait_Release (X : in out Integer);
      Unlocked : Boolean := False;
   end Gate;

   protected body Gate is
      entry Request (X : in out Integer) when True is
      begin
         if not Unlocked then
            requeue Wait_Release;
         end if;
      end Request;

      entry Wait_Release (X : in out Integer) when Unlocked is
      begin
         null;
      end Wait_Release;

      procedure Unlock is
      begin
         Unlocked := True;
      end Unlock;
   end Gate;

   task Unlocker;
   task body Unlocker is
   begin
      delay 0.01;
      Gate.Unlock;
   end Unlocker;

   Value : Integer := 7;
begin
   Gate.Request (Value);
   Ada.Text_IO.Put_Line (Integer'Image (Value));
end Requeue_Demo;
