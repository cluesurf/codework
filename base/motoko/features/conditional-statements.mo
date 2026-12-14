import Buffer "mo:base/Buffer";

func recordSign(n : Int, log : Buffer.Buffer<Text>) {
  if (n > 0) {
    log.add("pos");
  } else if (n == 0) {
    log.add("zero");
  } else {
    log.add("neg");
  };
};

let log = Buffer.Buffer<Text>(3);
recordSign(4, log);
recordSign(0, log);
recordSign(-9, log);

assert (Buffer.toArray(log) == ["pos", "zero", "neg"]);
