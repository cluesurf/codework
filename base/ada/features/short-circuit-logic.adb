with Ada.Text_IO;

procedure Short_Circuit_Logic is
   Probe_Count : Natural := 0;

   function Safe_Divides (Divisor, Dividend : Integer) return Boolean is
   begin
      return Divisor /= 0 and then (Dividend mod Divisor = 0);
   end Safe_Divides;

   function Probe_Side_Effect return Boolean is
   begin
      Probe_Count := Probe_Count + 1;
      return True;
   end Probe_Side_Effect;

   Divides : constant Boolean := Safe_Divides (0, 10);
   Skipped : constant Boolean := True or else Probe_Side_Effect;
begin
   Ada.Text_IO.Put_Line (Boolean'Image (Divides));
   Ada.Text_IO.Put_Line
     (Boolean'Image (Skipped) & " probes=" & Natural'Image (Probe_Count));
end Short_Circuit_Logic;
