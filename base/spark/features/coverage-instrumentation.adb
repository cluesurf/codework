-- Instrument and report branch coverage with GNATcoverage:
--   gnatcov instrument -P project.gpr --level=stmt+decision
--   gprbuild -P project.gpr --src-subdirs=gnatcov-instr
--   gnatcov coverage --level=stmt+decision --annotate=xcov *.srctrace
procedure Coverage_Instrumentation with SPARK_Mode => On is
   function Classify (N : Integer) return String is
   begin
      if N >= 0 then
         return "positive";
      else
         return "negative";
      end if;
   end Classify;
begin
   -- Exercising only the positive branch records 1 hit on positive, 0 on negative.
   pragma Assert (Classify (5) = "positive");
end Coverage_Instrumentation;
