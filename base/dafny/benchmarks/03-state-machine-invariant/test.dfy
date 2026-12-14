include "code.dfy"

method VerifyStateMachineInvariant()
{
  var trace := [RequestOne, EnterOne, RequestTwo, LeaveOne, EnterTwo];
  var finalState := RunTrace(InitialState(), trace);

  assert finalState == ProtocolState(Idle, Critical, Second);

  ReachableMutualExclusion(trace);
  assert MutualExclusion(finalState);
}
