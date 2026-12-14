// Uses AngelScript's standard contextmgr and scriptdictionary add-ons
void emitSteps(dictionary@ state) {
    state["last"] = "step-1";
    yield();
    state["last"] = "step-2";
    yield();
}

void worker(dictionary@ args) {
    emitSteps(args);
    args["last"] = "done";
}

void main() {
    dictionary state;
    createCoRoutine(worker, state);
}
