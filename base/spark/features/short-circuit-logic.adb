procedure Short_Circuit_Logic with SPARK_Mode => On is
   Probe_Count : Natural := 0;

   function Safe_Divides (Divisor, Dividend : Integer) return Boolean is
      (Divisor /= 0 and then (Dividend mod Divisor = 0))
   with
      Pre => not (Dividend = Integer'First and then Divisor = -1);

   function Probe_Side_Effect return Boolean with SPARK_Mode => Off is
   begin
      Probe_Count := Probe_Count + 1;
      return True;
   end Probe_Side_Effect;

   procedure Check_Short_Circuit with SPARK_Mode => Off is
      Skipped : constant Boolean := True or else Probe_Side_Effect;
   begin
      pragma Assert (Skipped and then Probe_Count = 0);
   end Check_Short_Circuit;
begin
   pragma Assert (not Safe_Divides (0, 10));
   pragma Assert (Safe_Divides (2, 10));
   Check_Short_Circuit;
end Short_Circuit_Logic;
