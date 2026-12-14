procedure Selective_Imports with SPARK_Mode => On is
   package Stats is
      function Min (A, B : Integer) return Integer is
         (if A < B then A else B);
      function Max (A, B : Integer) return Integer is
         (if A > B then A else B);
      function Abs_Val (X : Integer) return Integer is
         (if X < 0 then -X else X);
   end Stats;

   -- Selectively import only Min and Max without opening the full package.
   function Min (A, B : Integer) return Integer renames Stats.Min;
   function Max (A, B : Integer) return Integer renames Stats.Max;
begin
   pragma Assert (Min (3, 7) = 3);
   pragma Assert (Max (3, 7) = 7);
   -- Unqualified Abs_Val (-3) is an unbound-name compile error.
end Selective_Imports;
