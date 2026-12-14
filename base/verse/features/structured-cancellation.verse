using { /Verse.org/Simulation }

scope_runner := class:
    var SlowWorkerCancelled : logic = false

    FastFail(ShouldFail : logic)<suspends> : string =
        if (ShouldFail?):
            return "failed_fast"
        Sleep(0.05)
        "fast_ok"

    SlowWorker()<suspends> : string =
        defer:
            set SlowWorkerCancelled = true
        loop:
            Sleep(0.02)

    RunScope(FailFast : logic)<suspends> : tuple(string, logic) =
        Outcome := race:
            FastFail(FailFast)
            SlowWorker()
        (Outcome, SlowWorkerCancelled)
