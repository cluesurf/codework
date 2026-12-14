let runWithCleanup = (shouldFail: bool, log: MutArray<str>) => {
  try {
    log.push("open");
    if shouldFail {
      throw "boom";
    }
  } finally {
    log.push("closed");
  }
};

let okLog = MutArray<str>[];
runWithCleanup(false, okLog);
assert(okLog.join(",") == "open,closed");

let errLog = MutArray<str>[];
try { runWithCleanup(true, errLog); } catch {}
assert(errLog.join(",") == "open,closed");
