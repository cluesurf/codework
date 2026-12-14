pragma Restrictions (No_Allocators);

procedure Stack_Only_Types with SPARK_Mode => On is
   type Byte_Array is array (Positive range <>) of Natural;

   -- Limited type with an anonymous access discriminant is statically stack-bound.
   type Byte_Cursor (Data : not null access constant Byte_Array) is limited record
      Position : Positive := 1;
   end record;

   procedure Advance (Cursor : in out Byte_Cursor; Value : out Natural) with
      Pre => Cursor.Position < Cursor.Data'Last
   is
   begin
      Cursor.Position := Cursor.Position + 1;
      Value := Cursor.Data (Cursor.Position);
   end Advance;

   Bytes  : aliased constant Byte_Array := (1, 2, 3);
   Cursor : Byte_Cursor (Bytes'Access);
   Second : Natural;
begin
   Advance (Cursor, Second);
   pragma Assert (Second = 2);
end Stack_Only_Types;
