with Ada.Text_IO;

procedure Line_Comments is
   -- Return twice the given integer value.
   function Double_Value (N : Integer) return Integer is
   begin
      return 2 * N;  -- multiply input by 2
   end Double_Value;
begin
   Ada.Text_IO.Put_Line (Integer'Image (Double_Value (6)));
   Ada.Text_IO.Put_Line (Integer'Image (Double_Value (-3)));
end Line_Comments;
