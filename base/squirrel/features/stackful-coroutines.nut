function nestedYield() {
    suspend("step-1");
    suspend("step-2");
}

function worker() {
    nestedYield();
    return "done";
}

local co = newthread(worker);
local first = co.call();
local second = co.wakeup();
local done = co.wakeup();
print(first + ", " + second + ", " + done + "\n");
