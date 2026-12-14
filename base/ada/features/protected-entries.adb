with Ada.Text_IO;

procedure Protected_Entries is
   protected Single_Buffer is
      entry Read (Item : out Integer);
      procedure Write (Value : Integer);
   private
      Stored   : Integer := 0;
      Has_Data : Boolean := False;
   end Single_Buffer;

   protected body Single_Buffer is
      entry Read (Item : out Integer) when Has_Data is
      begin
         Item := Stored;
         Has_Data := False;
      end Read;

      procedure Write (Value : Integer) is
      begin
         Stored := Value;
         Has_Data := True;
      end Write;
   end Single_Buffer;

   task Writer;
   task body Writer is
   begin
      Single_Buffer.Write (88);
   end Writer;

   Received : Integer;
begin
   Single_Buffer.Read (Received);
   Ada.Text_IO.Put_Line (Integer'Image (Received));
end Protected_Entries;
