with Interfaces;

procedure Verified_Bounded_Execution with SPARK_Mode => On is
   type Packet_Header is array (1 .. 8) of Interfaces.Unsigned_8;

   -- Bounded 8-iteration scan proves Always_Terminates and bounds safety.
   function Scan_Header (Header : Packet_Header) return Natural with
      Always_Terminates,
      Post => Scan_Header'Result <= 8 * 255
   is
      Checksum : Natural := 0;
   begin
      for I in Header'Range loop
         pragma Loop_Invariant (Checksum <= (I - 1) * 255);
         Checksum := Checksum + Natural (Header (I));
      end loop;
      return Checksum;
   end Scan_Header;

   -- An unbounded "while X /= 0 loop" without a Loop_Variant fails proof.
   Sample : constant Packet_Header := (1, 2, 3, 4, 5, 6, 7, 8);
begin
   pragma Assert (Scan_Header (Sample) = 36);
end Verified_Bounded_Execution;
