% Mutable local bindings update in place on each assignment
finalScore = computeScore();
assert(finalScore == 40);

function score = computeScore()
    score = 10;
    score = score + 15;
    score = 40;
end
