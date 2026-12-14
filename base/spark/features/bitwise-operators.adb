procedure Bitwise_Operators with SPARK_Mode => On is
   type Nibble is mod 2 ** 4;

   Mask_A : constant Nibble := 2#1100#;
   Mask_B : constant Nibble := 2#1010#;

   Bit_And : constant Nibble := Mask_A and Mask_B;
   Bit_Or  : constant Nibble := Mask_A or Mask_B;
   Bit_Xor : constant Nibble := Mask_A xor Mask_B;
   Bit_Not : constant Nibble := not Mask_A;
begin
   pragma Assert (Bit_And = 8);
   pragma Assert (Bit_Or = 14);
   pragma Assert (Bit_Xor = 6);
   pragma Assert (Bit_Not = 3);
end Bitwise_Operators;
