package Code with SPARK_Mode => On is

   Maximum_Capacity : constant := 8;
   subtype Buffer_Index is Positive range 1 .. Maximum_Capacity;
   subtype Buffer_Length is Natural range 0 .. Maximum_Capacity;

   type Int_Array is array (Buffer_Index) of Integer;

   type Sorted_Buffer is record
      Items  : Int_Array := (others => 0);
      Length : Buffer_Length := 0;
   end record;

   function Is_Sorted (Buffer : Sorted_Buffer) return Boolean is
     (for all I in 1 .. Buffer.Length =>
        (for all J in I .. Buffer.Length =>
           Buffer.Items (I) <= Buffer.Items (J)))
   with Ghost;

   function Contains_Value (Buffer : Sorted_Buffer; Value : Integer) return Boolean is
     (for some I in 1 .. Buffer.Length => Buffer.Items (I) = Value)
   with Ghost;

   function Insert_Sorted (X : Integer; Buffer : Sorted_Buffer) return Sorted_Buffer with
     Pre  => Buffer.Length < Maximum_Capacity and then Is_Sorted (Buffer),
     Post =>
       Insert_Sorted'Result.Length = Buffer.Length + 1 and then
       Is_Sorted (Insert_Sorted'Result) and then
       Contains_Value (Insert_Sorted'Result, X) and then
       (for all Y in Integer =>
          Contains_Value (Insert_Sorted'Result, Y) =
            (Y = X or else Contains_Value (Buffer, Y)));

end Code;
