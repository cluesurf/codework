pragma Assertion_Policy (Check);

with Ada.Text_IO;

procedure Contract_Inheritance is
   package Queues is
      type Item_Array is array (1 .. 16) of Integer;
      type Queue is tagged private;
      function Size (Self : Queue) return Natural;
      function Last_Item (Self : Queue) return Integer;

      procedure Push (Self : in out Queue; X : Integer)
        with Pre'Class  => X > 0,
             Post'Class => Size (Self) = Size (Self)'Old + 1;

      type Zero_Queue is new Queue with private;

      overriding procedure Push (Self : in out Zero_Queue; X : Integer)
        with Pre'Class  => X >= 0,
             Post'Class => Last_Item (Self) = X;
   private
      type Queue is tagged record
         Data  : Item_Array := (others => 0);
         Count : Natural := 0;
      end record;

      type Zero_Queue is new Queue with null record;
   end Queues;

   package body Queues is
      function Size (Self : Queue) return Natural is (Self.Count);
      function Last_Item (Self : Queue) return Integer is (Self.Data (Self.Count));

      procedure Push (Self : in out Queue; X : Integer) is
      begin
         Self.Count := Self.Count + 1;
         Self.Data (Self.Count) := X;
      end Push;

      overriding procedure Push (Self : in out Zero_Queue; X : Integer) is
      begin
         Self.Count := Self.Count + 1;
         Self.Data (Self.Count) := X;
      end Push;
   end Queues;

   Target : Queues.Zero_Queue;
begin
   Target.Push (0);
   Target.Push (5);
   Ada.Text_IO.Put_Line
     ("size=" & Natural'Image (Target.Size) & " last=" & Integer'Image (Target.Last_Item));
end Contract_Inheritance;
