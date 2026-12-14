define function compare-symbols () => (same :: <boolean>, different :: <boolean>)
  let left = #"ready";
  let right = #"ready";
  let other = #"paused";
  values(left == right, left == other)
end function;

compare-symbols(); // #t, #f
