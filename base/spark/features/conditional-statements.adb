procedure Conditional_Statements with SPARK_Mode => On is
   type Tag_Entry is record
      Text : String (1 .. 4);
      Last : Positive range 1 .. 4;
   end record;

   type Tag_Array is array (1 .. 4) of Tag_Entry;

   type Sign_Log is record
      Items  : Tag_Array := (others => (Text => "    ", Last => 1));
      Length : Natural range 0 .. 4 := 0;
   end record;

   procedure Record_Sign (N : Integer; Log : in out Sign_Log) with
      Pre  => Log.Length < 4,
      Post => Log.Length = Log.Length'Old + 1
   is
   begin
      Log.Length := Log.Length + 1;
      if N > 0 then
         Log.Items (Log.Length) := (Text => "pos ", Last => 3);
      elsif N = 0 then
         Log.Items (Log.Length) := (Text => "zero", Last => 4);
      else
         Log.Items (Log.Length) := (Text => "neg ", Last => 3);
      end if;
   end Record_Sign;

   Log : Sign_Log;
begin
   Record_Sign (4, Log);
   Record_Sign (0, Log);
   Record_Sign (-9, Log);
   pragma Assert (Log.Items (1).Text (1 .. Log.Items (1).Last) = "pos");
   pragma Assert (Log.Items (2).Text (1 .. Log.Items (2).Last) = "zero");
   pragma Assert (Log.Items (3).Text (1 .. Log.Items (3).Last) = "neg");
end Conditional_Statements;
