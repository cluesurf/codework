@0xc292bb1e6fc34634;

interface PingService {
  recordPing @0 () -> (done :Void);
  verifyUnit @1 (done :Void) -> (matchesUnit :Bool);
}

struct PingReceipt {
  done @0 :Void = void;
  matchesUnit @1 :Bool = true;
}

const unitLiteral :Void = void;
const sampleReceipt :PingReceipt = (done = .unitLiteral, matchesUnit = true);
