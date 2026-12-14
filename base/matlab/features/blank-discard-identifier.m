% '~' discards unwanted unpacked outputs and unused parameters
assert(secondValue({10, 42}) == 42);
assert(secondValue({"skip", "keep"}) == "keep");
assert(keepSecond("ignored", 99) == 99);

function result = secondValue(pair)
    [~, result] = deal(pair{:});
end

function kept = keepSecond(~, kept)
end
