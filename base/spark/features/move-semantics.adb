with Ada.Unchecked_Deallocation;

procedure Move_Semantics with SPARK_Mode => On is
   type Text_Ptr is access String;

   procedure Free is new Ada.Unchecked_Deallocation (String, Text_Ptr);

   procedure Consume (Text : in out Text_Ptr; Len : out Natural) with
      Pre  => Text /= null,
      Post => Text = null
   is
   begin
      Len := Text'Length;
      Free (Text);
   end Consume;

   Owned  : Text_Ptr := new String'("hello");
   Moved  : Text_Ptr := Owned;
   Length : Natural;
begin
   -- Reading Owned after the move is rejected statically by SPARK ownership rules.
   Consume (Moved, Length);
   pragma Assert (Length = 5 and then Moved = null);
end Move_Semantics;
