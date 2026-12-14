with Ada.Characters.Latin_1;
with Ada.Command_Line;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Main is
   function Img (Value : Long_Long_Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Long_Long_Integer'Image (Value), Ada.Strings.Left);
   end Img;

   function Img_Int (Value : Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Integer'Image (Value), Ada.Strings.Left);
   end Img_Int;

   type Node;
   type Node_Access is access Node;
   type Node is record
      Left  : Node_Access := null;
      Right : Node_Access := null;
   end record;

   procedure Free_Node is new Ada.Unchecked_Deallocation (Node, Node_Access);

   function Make_Tree (Depth : Natural) return Node_Access is
   begin
      if Depth = 0 then
         return new Node'(Left => null, Right => null);
      else
         return new Node'(Left => Make_Tree (Depth - 1), Right => Make_Tree (Depth - 1));
      end if;
   end Make_Tree;

   function Check_Tree (Tree : Node_Access) return Long_Long_Integer is
   begin
      if Tree.Left = null then
         return 1;
      end if;
      return 1 + Check_Tree (Tree.Left) + Check_Tree (Tree.Right);
   end Check_Tree;

   procedure Destroy_Tree (Tree : in out Node_Access) is
   begin
      if Tree = null then
         return;
      end if;
      Destroy_Tree (Tree.Left);
      Destroy_Tree (Tree.Right);
      Free_Node (Tree);
   end Destroy_Tree;

   HT            : constant Character := Ada.Characters.Latin_1.HT;
   Min_Depth     : constant Integer := 4;
   Requested     : Integer := 14;
   Effective_Max : Integer;
   Stretch_Depth : Integer;
   Stretch_Tree  : Node_Access;
   Long_Lived    : Node_Access;
   Depth         : Integer;
   Iterations    : Long_Long_Integer;
   Total         : Long_Long_Integer;
   Temp_Tree     : Node_Access;
begin
   if Ada.Command_Line.Argument_Count >= 1 then
      Requested := Integer'Value (Ada.Command_Line.Argument (1));
   end if;

   if Requested < Min_Depth + 2 then
      Effective_Max := Min_Depth + 2;
   else
      Effective_Max := Requested;
   end if;
   Stretch_Depth := Effective_Max + 1;

   Stretch_Tree := Make_Tree (Natural (Stretch_Depth));
   Ada.Text_IO.Put_Line
     ("stretch tree of depth " & Img_Int (Stretch_Depth) & HT &
      " check: " & Img (Check_Tree (Stretch_Tree)));
   Destroy_Tree (Stretch_Tree);

   Long_Lived := Make_Tree (Natural (Effective_Max));

   Depth := Min_Depth;
   while Depth <= Effective_Max loop
      Iterations := Long_Long_Integer (2) ** Natural (Effective_Max - Depth + Min_Depth);
      Total := 0;
      for I in 1 .. Iterations loop
         Temp_Tree := Make_Tree (Natural (Depth));
         Total := Total + Check_Tree (Temp_Tree);
         Destroy_Tree (Temp_Tree);
      end loop;
      Ada.Text_IO.Put_Line
        (Img (Iterations) & HT & " trees of depth " & Img_Int (Depth) & HT &
         " check: " & Img (Total));
      Depth := Depth + 2;
   end loop;

   Ada.Text_IO.Put_Line
     ("long lived tree of depth " & Img_Int (Effective_Max) & HT &
      " check: " & Img (Check_Tree (Long_Lived)));
   Destroy_Tree (Long_Lived);
end Main;
