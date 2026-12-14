procedure Protected_Entries with SPARK_Mode => On is
   protected Single_Buffer is
      entry Read (Value : out Integer);
      procedure Write (V : Integer);
   private
      Item     : Integer := 0;
      Has_Data : Boolean := False;
   end Single_Buffer;

   protected body Single_Buffer is
      entry Read (Value : out Integer) when Has_Data is
      begin
         Value := Item;
         Has_Data := False;
      end Read;

      procedure Write (V : Integer) is
      begin
         Item := V;
         Has_Data := True;
      end Write;
   end Single_Buffer;

   Received : Integer := 0;
begin
   declare
      task Writer;
      task Reader;

      task body Writer is
      begin
         Single_Buffer.Write (88);
      end Writer;

      task body Reader is
      begin
         Single_Buffer.Read (Received);
      end Reader;
   begin
      null;
   end;
   pragma Assert (Received = 88);
end Protected_Entries;
