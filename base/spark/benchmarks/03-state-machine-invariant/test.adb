with Code; use Code;

procedure Test with SPARK_Mode => On is
   Trace : constant Action_Trace :=
     (Request_One, Enter_One, Request_Two, Leave_One, Enter_Two);
   Final_State : Protocol_State;
begin
   Final_State := Run_Trace (Trace);
   pragma Assert (Safety_Invariant (Final_State));
   pragma Assert (Mutual_Exclusion (Final_State));
end Test;
