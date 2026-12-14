% Variables carry runtime type tags and can be rebound across types
results = dynamicSequence();
assert(isequal(results, [15, 3]));

function results = dynamicSequence()
    slot = 10;
    numericResult = slot + 5;
    slot = "ten";
    textLength = strlength(slot);
    results = [numericResult, textLength];
end
