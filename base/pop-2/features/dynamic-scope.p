comment POP-2 vars are dynamically scoped across active call frames;
vars scale;
2 -> scale;

function scaled value;
  value * scale
end;

function with_scale_ten value;
  vars scale;
  10 -> scale;
  scaled(value)
end;

scaled(4) =>
with_scale_ten(4) =>
