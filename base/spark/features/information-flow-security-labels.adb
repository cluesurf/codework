procedure Information_Flow_Security_Labels with SPARK_Mode => On is
   type Secret_Int is new Integer;
   type Public_Int is new Integer;

   -- Distinct types plus SPARK Depends enforce Public <= Secret flow statically.
   procedure Process_Request
     (Pin        : Secret_Int;
      Public_In  : Public_Int;
      Masked     : out Secret_Int;
      Public_Log : out Public_Int)
   with
      Depends => (Masked => Pin, Public_Log => Public_In),
      Pre     => Pin < Secret_Int'Last
   is
   begin
      Masked := Pin + 1;
      Public_Log := Public_In;
      -- Flowing Pin into Public_Log fails both type checking and Depends proof.
   end Process_Request;

   Secret_Out : Secret_Int;
   Public_Out : Public_Int;
begin
   Process_Request (Pin => 1234, Public_In => 7,
                    Masked => Secret_Out, Public_Log => Public_Out);
   pragma Assert (Secret_Out = 1235 and then Public_Out = 7);
end Information_Flow_Security_Labels;
