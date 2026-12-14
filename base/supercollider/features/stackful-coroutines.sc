(
var emitSteps = {
    "step1".yield;
    "step2".yield;
};
var worker = Routine({
    emitSteps.value;
    "done".yield;
});
[worker.next, worker.next, worker.next].postln;
)
