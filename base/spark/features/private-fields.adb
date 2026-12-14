procedure Private_Fields with SPARK_Mode => On is
   package Counters is
      type Secret_Counter is tagged private;

      function Create return Secret_Counter;

      procedure Next (Self : in out Secret_Counter; Value : out Positive);
   private
      type Secret_Counter is tagged record
         Count : Natural := 0;
      end record;
   end Counters;

   package body Counters is
      function Create return Secret_Counter is (Count => 0);

      procedure Next (Self : in out Secret_Counter; Value : out Positive) is
      begin
         Self.Count := Self.Count + 1;
         Value := Self.Count;
      end Next;
   end Counters;

   Counter       : Counters.Secret_Counter := Counters.Create;
   First, Second : Positive;
begin
   Counter.Next (First);
   Counter.Next (Second);
   -- Accessing Counter.Count directly outside Counters fails at compile time.
   pragma Assert (First = 1 and then Second = 2);
end Private_Fields;
