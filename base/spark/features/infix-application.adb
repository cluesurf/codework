procedure Infix_Application with SPARK_Mode => On is
   function Divides (A, B : Positive) return Boolean is (B mod A = 0);

   -- Ada/SPARK lets operator symbols rename binary functions for infix use.
   function "/" (A, B : Positive) return Boolean renames Divides;

   Exact : constant Boolean := 3 / 12;
   Not_Exact : constant Boolean := 5 / 12;
begin
   pragma Assert (Exact);
   pragma Assert (not Not_Exact);
end Infix_Application;
