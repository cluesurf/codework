function buf = TrackedBuffer(label)
    buf = tlist(["tracked", "label"], label);
endfunction

// Scilab 6 tracks internal values with deterministic reference counts
first = TrackedBuffer("alpha");
second = first;       // refcount = 2
clear first;          // refcount = 1; second keeps buffer alive
alive = second.label; // "alpha"
clear second;         // refcount = 0; released immediately
disp(alive);
