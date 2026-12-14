comment Self-recursive local function binding computes factorial(5);
function compute_fact;
  function factorial n;
    if n =< 1 then 1
    else n * factorial(n - 1)
    close
  end;
  factorial(5)
end;

compute_fact() =>
