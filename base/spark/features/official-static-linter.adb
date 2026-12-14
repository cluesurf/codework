-- Official Ada/SPARK static linter:
--   gnatcheck -P project.gpr +RUnused_Entities +RBoolean_Relational_Operators
-- Also enforced via `gnatprove --mode=flow` and GNAT `-gnatwa`.
procedure Official_Static_Linter with SPARK_Mode => On is
   -- Linter flags both `Temp : constant Integer := 5;` (unused variable)
   -- and `if Flag = True then` (redundant boolean comparison).
   function Check_Flag (Flag : Boolean) return Boolean is (Flag);
begin
   pragma Assert (Check_Flag (True));
   pragma Assert (not Check_Flag (False));
end Official_Static_Linter;
