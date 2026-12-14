function firstEven
  input Integer nums[:];
  output Integer found;
algorithm
  for n in nums loop
    if mod(n, 2) == 0 then
      found := n;
      return;
    end if;
  end for;
  found := -1;
end firstEven;
