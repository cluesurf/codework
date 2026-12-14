-- Generate API documentation with GNATdoc: `gnatdoc -P project.gpr`
procedure Built_In_Documentation_Generator with SPARK_Mode => On is
   --  Compute the tax-inclusive total for a base price.
   --  @param Price Base item price (non-negative).
   --  @param Rate  Fractional tax rate (for example 0.08).
   --  @return Total price including tax.
   function Add_Tax (Price, Rate : Float) return Float is
      (Price * (1.0 + Rate))
   with
      Pre => Price in 0.0 .. 1_000_000.0 and then Rate in 0.0 .. 1.0;
begin
   pragma Assert (abs (Add_Tax (100.0, 0.08) - 108.0) < 1.0e-4);
end Built_In_Documentation_Generator;
