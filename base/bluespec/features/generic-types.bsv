import List::*;

function t firstOrDefault(List#(t) items, t fallback);
    if (List::null(items))
        return fallback;
    else
        return List::head(items);
endfunction

Int#(32) firstInt = firstOrDefault(cons(10, cons(20, nil)), 0); // 10
String firstStr = firstOrDefault(nil, "none");                  // "none"
