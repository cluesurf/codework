% onCleanup ties deterministic release to lexical function exit, even on error
assert(isequal(runWithLock(false), ["acquired", "work", "released"]));
assert(isequal(runWithLock(true), ["acquired", "released"]));

function log = runWithLock(shouldFail)
    log = string.empty;

    function releaseLock()
        log(end + 1) = "released";
    end

    function executeWork()
        log(end + 1) = "acquired";
        guard = onCleanup(@releaseLock); %#ok<NASGU>
        if shouldFail
            error("Lock:WorkFailed", "Simulated failure inside resource scope.");
        end
        log(end + 1) = "work";
    end

    try
        executeWork();
    catch
    end
end
