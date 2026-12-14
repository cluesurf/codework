package body Code with SPARK_Mode => On is

   function Initial_State return Protocol_State is
   begin
      return (Process_One => Idle, Process_Two => Idle, Owner => Nobody);
   end Initial_State;

   function Step_Action (State : Protocol_State; Step : Action) return Protocol_State is
      Next : Protocol_State := State;
   begin
      case Step is
         when Request_One =>
            if Next.Process_One = Idle then
               Next.Process_One := Waiting;
            end if;
         when Enter_One =>
            if Next.Process_One = Waiting and then Next.Owner = Nobody then
               Next.Process_One := Critical;
               Next.Owner := First;
            end if;
         when Leave_One =>
            if Next.Process_One = Critical and then Next.Owner = First then
               Next.Process_One := Idle;
               Next.Owner := Nobody;
            end if;
         when Request_Two =>
            if Next.Process_Two = Idle then
               Next.Process_Two := Waiting;
            end if;
         when Enter_Two =>
            if Next.Process_Two = Waiting and then Next.Owner = Nobody then
               Next.Process_Two := Critical;
               Next.Owner := Second;
            end if;
         when Leave_Two =>
            if Next.Process_Two = Critical and then Next.Owner = Second then
               Next.Process_Two := Idle;
               Next.Owner := Nobody;
            end if;
      end case;
      return Next;
   end Step_Action;

   function Run_Trace (Actions : Action_Trace) return Protocol_State is
      State : Protocol_State := Initial_State;
   begin
      for Index in Actions'Range loop
         pragma Loop_Invariant (Safety_Invariant (State) and then Mutual_Exclusion (State));
         State := Step_Action (State, Actions (Index));
      end loop;
      return State;
   end Run_Trace;

end Code;
