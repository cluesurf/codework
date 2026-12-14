with Code; use Code;

procedure Test with SPARK_Mode => On is
   Sample  : constant Sorted_Buffer :=
     (Items => (1, 4, 7, 0, 0, 0, 0, 0), Length => 3);
   Updated : Sorted_Buffer;
begin
   pragma Assert (Is_Sorted (Sample));
   Updated := Insert_Sorted (5, Sample);
   pragma Assert (Is_Sorted (Updated));
   pragma Assert (Updated.Length = 4);
   pragma Assert (Contains_Value (Updated, 5));
   pragma Assert (Contains_Value (Updated, 4));
end Test;
