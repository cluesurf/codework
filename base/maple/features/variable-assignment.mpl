# Mutable local bindings are updated with := and retain the most recent value.
UpdateScore := proc()
    local score;
    score := 10;
    score := score + 15;
    score := 40;
    return score;
end proc:

print(UpdateScore()); # 40
