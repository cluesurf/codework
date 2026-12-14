# The ::uneval parameter modifier defers evaluation so each reference re-runs the argument.
tick_count := 0:

NextTick := proc()
    global tick_count;
    tick_count := tick_count + 1;
    return tick_count;
end proc:

RepeatTwice := proc(value_expression::uneval)
    return eval(value_expression) + eval(value_expression);
end proc:

print(RepeatTwice(NextTick())); # 3 (1 + 2)
print(RepeatTwice(NextTick())); # 7 (3 + 4)
