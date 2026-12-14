with Interfaces;

procedure Volatile_Access with SPARK_Mode => On is
   Status_Register : Interfaces.Unsigned_32 := 0 with
      Volatile,
      Async_Readers,
      Async_Writers,
      Effective_Reads,
      Effective_Writes;

   First_Read  : Interfaces.Unsigned_32;
   Second_Read : Interfaces.Unsigned_32;
begin
   -- Both volatile stores and loads are emitted verbatim in program order.
   Status_Register := 16#1#;
   Status_Register := 16#2#;
   First_Read := Status_Register;
   Second_Read := Status_Register;
   pragma Unreferenced (First_Read, Second_Read);
end Volatile_Access;
