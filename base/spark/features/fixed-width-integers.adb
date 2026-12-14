with Interfaces;
use type Interfaces.Integer_8;
use type Interfaces.Unsigned_16;
use type Interfaces.Integer_64;

procedure Fixed_Width_Integers with SPARK_Mode => On is
   Small   : constant Interfaces.Integer_8 := 127;
   Port    : constant Interfaces.Unsigned_16 := 65535;
   Counter : constant Interfaces.Integer_64 := 1_000_000_000_000;
begin
   pragma Assert (Interfaces.Integer_8'Size / 8 = 1 and then Small = 127);
   pragma Assert (Interfaces.Unsigned_16'Size / 8 = 2 and then Port = 65535);
   pragma Assert (Interfaces.Integer_64'Size / 8 = 8 and then Counter > 0);
end Fixed_Width_Integers;
