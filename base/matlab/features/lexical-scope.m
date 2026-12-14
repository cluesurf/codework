% Nested functions resolve free variables from their lexical definition scope
assert(runLexicalDemo() == 15);

function answer = runLexicalDemo()
    base = 10;

    function total = addBase(x)
        total = x + base;
    end

    answer = invokeWithShadowedBase(@addBase);
end

function out = invokeWithShadowedBase(fn)
    base = 100;
    out = fn(5);
end
