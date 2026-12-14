procedure Contract_Inheritance with SPARK_Mode => On is
   package Queues is
      type Queue is tagged record
         Size      : Natural := 0;
         Last_Item : Integer := 0;
      end record;

      procedure Push (Self : in out Queue; X : Integer) with
         Pre'Class  => X > 0 and then Self.Size < 100,
         Post'Class => Self.Size = Self.Size'Old + 1;

      type Zero_Queue is new Queue with null record;

      -- Weakened specific precondition (X >= 0) and strengthened postcondition.
      overriding procedure Push (Self : in out Zero_Queue; X : Integer) with
         Pre        => X >= 0 and then Self.Size < 100,
         Post'Class => Self.Size = Self.Size'Old + 1
                       and then Self.Last_Item = X;
   end Queues;

   package body Queues is
      procedure Push (Self : in out Queue; X : Integer) is
      begin
         Self.Size := Self.Size + 1;
         Self.Last_Item := X;
      end Push;

      overriding procedure Push (Self : in out Zero_Queue; X : Integer) is
      begin
         Self.Size := Self.Size + 1;
         Self.Last_Item := X;
      end Push;
   end Queues;

   Q : Queues.Zero_Queue;
begin
   Q.Push (0);
   Q.Push (5);
   pragma Assert (Q.Size = 2 and then Q.Last_Item = 5);
end Contract_Inheritance;
