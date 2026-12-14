procedure Data_Race_Free_Type_Checking with SPARK_Mode => On is
   type Int_Array is array (1 .. 3) of Integer;
   type Slot_Index is range 1 .. 2;
   type Slot_Array is array (Slot_Index) of Integer;

   -- Shared immutable data may be read concurrently by multiple tasks.
   Data : constant Int_Array := (2, 4, 6);

   protected Results is
      procedure Store (Slot : Slot_Index; Value : Integer);
      function Read (Slot : Slot_Index) return Integer;
   private
      Slots : Slot_Array := (others => 0);
   end Results;

   protected body Results is
      procedure Store (Slot : Slot_Index; Value : Integer) is
      begin
         Slots (Slot) := Value;
      end Store;

      function Read (Slot : Slot_Index) return Integer is
      begin
         return Slots (Slot);
      end Read;
   end Results;

   function Sum_Data return Integer is (Data (1) + Data (2) + Data (3));
begin
   declare
      -- Sharing an unsynchronized mutable variable across tasks fails SPARK checks.
      task Reader_A;
      task Reader_B;
      task body Reader_A is begin Results.Store (1, Sum_Data); end Reader_A;
      task body Reader_B is begin Results.Store (2, Sum_Data); end Reader_B;
   begin
      null;
   end;
   pragma Assert (Results.Read (1) = 12 and then Results.Read (2) = 12);
end Data_Race_Free_Type_Checking;
