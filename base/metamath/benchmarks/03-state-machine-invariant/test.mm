$[ code.mm $]

trace-1 $p |- reach ( st waiting idle nobody ) $=
  p-idle p-idle o-nobody t-st
  p-wait p-idle o-nobody t-st
  reach-init
  p-idle o-nobody step-req1
  reach-step $.

trace-2 $p |- reach ( st critical idle first ) $=
  p-wait p-idle o-nobody t-st
  p-crit p-idle o-first t-st
  trace-1
  p-idle step-ent1
  reach-step $.

trace-3 $p |- reach ( st critical waiting first ) $=
  p-crit p-idle o-first t-st
  p-crit p-wait o-first t-st
  trace-2
  p-crit o-first step-req2
  reach-step $.

trace-4 $p |- reach ( st idle waiting nobody ) $=
  p-crit p-wait o-first t-st
  p-idle p-wait o-nobody t-st
  trace-3
  p-wait step-lv1
  reach-step $.

trace-5 $p |- reach ( st idle critical second ) $=
  p-idle p-wait o-nobody t-st
  p-idle p-crit o-second t-st
  trace-4
  p-idle step-ent2
  reach-step $.

verify-trace-mutex $p |- mutex ( st idle critical second ) $=
  p-idle p-crit o-second t-st
  trace-5
  reach-implies-mutex $.
