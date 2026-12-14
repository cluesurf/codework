# A finally clause executes cleanup on both normal returns and raised errors.
RunWithCleanup := proc(should_fail::truefalse, log::Array)
    try
        ArrayTools:-Append(log, "open");
        if should_fail then
            error "operation failed";
        end if;
    finally
        ArrayTools:-Append(log, "closed");
    end try;
end proc:

ok_log := Array(1..0):
RunWithCleanup(false, ok_log):
print(convert(ok_log, list)); # ["open", "closed"]

fail_log := Array(1..0):
try
    RunWithCleanup(true, fail_log);
catch:
end try:
print(convert(fail_log, list)); # ["open", "closed"]
