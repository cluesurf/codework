// PRISM MDP transition model for two-process mutual exclusion and request-response
mdp

module arbiter
  owner : [0..2] init 0;
  req_pending : bool init false;
  granted : bool init false;

  [step] owner=0 & !req_pending & !granted -> 1.0 : (owner'=0) & (req_pending'=false) & (granted'=false);
  [step] owner=0 & !req_pending & !granted -> 1.0 : (owner'=1) & (req_pending'=false) & (granted'=false);
  [step] owner=0 & !req_pending & !granted -> 1.0 : (owner'=2) & (req_pending'=false) & (granted'=false);
  [step] owner=0 & !req_pending & !granted -> 1.0 : (owner'=0) & (req_pending'=true) & (granted'=false);
  [step] owner=1 -> 1.0 : (owner'=0) & (granted'=false);
  [step] owner=2 -> 1.0 : (owner'=0) & (granted'=false);
  [step] owner=0 & req_pending -> 1.0 : (owner'=0) & (req_pending'=false) & (granted'=true);
  [step] owner=0 & !req_pending & granted -> 1.0 : (owner'=0) & (req_pending'=false) & (granted'=false);
endmodule

formula cs1 = (owner = 1);
formula cs2 = (owner = 2);
formula req = req_pending;
formula grant = granted;
