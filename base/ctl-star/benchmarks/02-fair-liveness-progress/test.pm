// PRISM MDP transition model for strong-fairness starvation-freedom
mdp

module protocol
  phase : [0..2] init 0;
  took : bool init false;

  [step] phase=0 -> 1.0 : (phase'=0) & (took'=false);
  [step] phase=0 -> 1.0 : (phase'=1) & (took'=false);
  [step] phase=1 -> 1.0 : (phase'=1) & (took'=false);
  [step] phase=1 -> 1.0 : (phase'=2) & (took'=true);
  [step] phase=2 -> 1.0 : (phase'=0) & (took'=false);
endmodule

formula try = (phase = 1);
formula enabled = (phase = 1);
formula cs = (phase = 2);
formula taken = took;
