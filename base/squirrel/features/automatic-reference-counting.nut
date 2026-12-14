class TrackedBuffer {
    label = null;
    constructor(label) { this.label = label; }
}

local first = TrackedBuffer("alpha");
local second = first;
local probe = first.weakref();
first = null;
local aliveAfterFirst = probe.ref() != null;
second = null;
local aliveAfterSecond = probe.ref() != null;
print(aliveAfterFirst + " -> " + aliveAfterSecond + "\n");
