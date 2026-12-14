% assert verifies a precondition and raises an error when violated
assert(positiveRatio(10, 2) == 5);

failed = false;
try
    positiveRatio(10, 0);
catch
    failed = true;
end
assert(failed);

function ratio = positiveRatio(numerator, denominator)
    assert(denominator > 0, "Denominator must be positive.");
    ratio = numerator / denominator;
end
