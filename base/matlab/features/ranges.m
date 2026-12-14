% Colon notation start:step:stop constructs a stepped numeric range
assert(sumEvenRange(2, 10, 2) == 30);

function total = sumEvenRange(startVal, stopVal, stepVal)
    progression = startVal:stepVal:stopVal;
    total = sum(progression);
end
