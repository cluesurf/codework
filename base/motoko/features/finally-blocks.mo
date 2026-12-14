import Buffer "mo:base/Buffer";
import Error "mo:base/Error";

actor CleanupRunner {
  func runWithCleanup(shouldFail : Bool, log : Buffer.Buffer<Text>) : async* () {
    try {
      log.add("open");
      if (shouldFail) {
        throw Error.reject("simulated failure");
      };
    } finally {
      log.add("closed");
    };
  };

  public func inspect(shouldFail : Bool) : async [Text] {
    let log = Buffer.Buffer<Text>(2);
    try {
      await* runWithCleanup(shouldFail, log);
    } catch (_) {};
    Buffer.toArray(log)
  };
};
