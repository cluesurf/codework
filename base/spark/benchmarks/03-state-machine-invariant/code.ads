package Code with SPARK_Mode => On is

   type Process_Phase is (Idle, Waiting, Critical);
   type Lock_Owner is (Nobody, First, Second);

   type Protocol_State is record
      Process_One : Process_Phase := Idle;
      Process_Two : Process_Phase := Idle;
      Owner       : Lock_Owner := Nobody;
   end record;

   type Action is (Request_One, Enter_One, Leave_One, Request_Two, Enter_Two, Leave_Two);
   type Action_Trace is array (Positive range <>) of Action;

   function Safety_Invariant (State : Protocol_State) return Boolean is
     ((if State.Process_One = Critical then State.Owner = First) and then
      (if State.Process_Two = Critical then State.Owner = Second));

   function Mutual_Exclusion (State : Protocol_State) return Boolean is
     (not (State.Process_One = Critical and then State.Process_Two = Critical));

   function Initial_State return Protocol_State with
     Post => Safety_Invariant (Initial_State'Result) and then
             Mutual_Exclusion (Initial_State'Result);

   function Step_Action (State : Protocol_State; Step : Action) return Protocol_State with
     Pre  => Safety_Invariant (State),
     Post => Safety_Invariant (Step_Action'Result) and then
             Mutual_Exclusion (Step_Action'Result);

   function Run_Trace (Actions : Action_Trace) return Protocol_State with
     Post => Safety_Invariant (Run_Trace'Result) and then
             Mutual_Exclusion (Run_Trace'Result);

end Code;
