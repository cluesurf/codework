package stats
  function min
    input Real a;
    input Real b;
    output Real m = if a < b then a else b;
  end min;
  function max
    input Real a;
    input Real b;
    output Real m = if a > b then a else b;
  end max;
  function abs
    input Real a;
    output Real m = if a < 0 then -a else a;
  end abs;
end stats;

model SelectiveImportDemo
  import stats.{min, max};
  // Only min and max are imported from stats; stats.abs is omitted
  constant Real lo = min(3.0, 7.0);
  constant Real hi = max(3.0, 7.0);
end SelectiveImportDemo;
