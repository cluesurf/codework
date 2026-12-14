# ::uneval captures the unevaluated call argument so both source form and value are available.
LabelExpr := proc(expr::uneval)
    local source_text, computed;
    source_text := StringTools:-SubstituteAll(sprintf("%a", expr), "%", "");
    computed := eval(InertForm:-Value(expr));
    return sprintf("%s = %a", source_text, computed);
end proc:

print(LabelExpr(2 %+ 3)); # "2 + 3 = 5"
print(LabelExpr(4 %* 5)); # "4 * 5 = 20"
