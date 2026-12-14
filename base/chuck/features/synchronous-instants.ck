Event ready, done;

fun void branchA() {
    <<< "ready at", now >>>;
    ready.broadcast();
}

fun void branchB() {
    ready => now;
    <<< "done at", now >>>;
    done.broadcast();
}

spork ~ branchB();
spork ~ branchA();
me.yield(); // both ready and done occur at logical time 0::samp
