begin
  integer ticks;
  integer procedure nextTick;
  begin
    ticks := ticks + 1;
    nextTick := ticks
  end;

  integer procedure repeatTwice(valueExpression);
    integer valueExpression;
    repeatTwice := valueExpression + valueExpression;

  ticks := 0;
  outinteger(1, repeatTwice(nextTick))
end
