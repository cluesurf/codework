@0xb0365fef6152a195;

# Every RPC method call is an asynchronous eventual send returning a promise.
interface Counter {
  double @0 (value :Int64) -> (result :Int64);
}

interface ResultCallback {
  onComplete @0 (value :Int64) -> ();
}

interface EventualClient {
  awaitEventualDouble @0 (
    counter :Counter,
    value :Int64,
    callback :ResultCallback
  ) -> (result :Int64);
}

const sampleInput :Int64 = 21;
const sampleOutput :Int64 = 42;
