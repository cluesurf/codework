@0x96769c1f58b091ee;

# Wire layout matches the aligned in-memory struct directly: id occupies
# word 0 and value occupies word 1, enabling direct reads with zero allocation.
struct MetricSample {
  id @0 :UInt64;
  value @1 :Float64;
}

struct ZeroCopyReadout {
  sample @0 :MetricSample;
  allocations @1 :UInt32 = 0;
}

interface MetricReader {
  readZeroCopy @0 (buffer :Data) -> (readout :ZeroCopyReadout);
}

const sampleMetric :MetricSample = (id = 7, value = 98.5);
const expectedReadout :ZeroCopyReadout = (sample = .sampleMetric, allocations = 0);
