with Ada.Text_IO;

procedure Private_Fields is
   package Counters is
      type Secret_Counter is tagged private;
      function Next (Self : in out Secret_Counter) return Positive;
   private
      type Secret_Counter is tagged record
         Count : Natural := 0;
      end record;
   end Counters;

   package body Counters is
      function Next (Self : in out Secret_Counter) return Positive is
      begin
         Self.Count := Self.Count + 1;
         return Self.Count;
      end Next;
   end Counters;

   Counter : Counters.Secret_Counter;
begin
   -- Counter.Count is rejected at compile time outside package Counters.
   Ada.Text_IO.Put_Line (Positive'Image (Counter.Next));
   Ada.Text_IO.Put_Line (Positive'Image (Counter.Next));
end Private_Fields;
