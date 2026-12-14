with Interfaces;

package Color_Abi is
   type Color is record
      Red   : Interfaces.Unsigned_8;
      Green : Interfaces.Unsigned_8;
      Blue  : Interfaces.Unsigned_8;
   end record
     with Convention => C;

   function Luminance (Item : Color) return Interfaces.Unsigned_8
     with Export,
          Convention    => C,
          External_Name => "luminance";
end Color_Abi;

package body Color_Abi is
   function Luminance (Item : Color) return Interfaces.Unsigned_8 is
      Weighted : constant Natural :=
        77 * Natural (Item.Red) +
        150 * Natural (Item.Green) +
        29 * Natural (Item.Blue);
   begin
      return Interfaces.Unsigned_8 (Weighted / 256);
   end Luminance;
end Color_Abi;
