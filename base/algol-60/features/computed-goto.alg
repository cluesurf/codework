begin
  procedure dispatch(opcode);
    value opcode; integer opcode;
  begin
    switch jump := L1, L2, L3;
    go to jump[opcode];
  L1: outstring(1, "add"); go to done;
  L2: outstring(1, "sub"); go to done;
  L3: outstring(1, "mul");
  done:
  end;

  dispatch(2)
end
