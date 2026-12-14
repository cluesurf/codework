% Local variables in MATLAB belong to the enclosing function, not nested blocks
assert(pickLabel(true) == "ready");
assert(pickLabel(false) == "");

function result = pickLabel(flag)
    if flag
        label = "ready";
    end
    if exist("label", "var")
        result = label;
    else
        result = "";
    end
end
