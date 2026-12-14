procedure Character_Literals with SPARK_Mode => On is
   Letter : constant Character := 'A';
   Omega  : constant Wide_Wide_Character := 'Ω';

   Letter_Code : constant Natural := Character'Pos (Letter);
   Omega_Code  : constant Natural := Wide_Wide_Character'Pos (Omega);
begin
   pragma Assert (Letter_Code = 65);
   pragma Assert (Omega_Code = 937);
end Character_Literals;
