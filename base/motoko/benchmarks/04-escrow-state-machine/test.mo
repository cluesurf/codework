import Code "code";

let escrow = Code.EscrowStateMachine("buyer", "seller", "arbiter", 500);

switch (escrow.fund("stranger", 500)) {
  case (#err(#Unauthorized)) {};
  case (_) { assert false };
};

switch (escrow.fund("buyer", 500)) {
  case (#ok(#Funded)) {};
  case (_) { assert false };
};

switch (escrow.release("buyer")) {
  case (#ok(#Released)) {};
  case (_) { assert false };
};

switch (escrow.refund("arbiter")) {
  case (#err(#InvalidTransition)) {};
  case (_) { assert false };
};
