@0x8726b17b64efe402;

# Omitted fields deterministically initialize to zero values:
# 0 for integers, 0.0 for floats, false for booleans, and "" for text.
struct Metrics {
  count @0 :Int64;
  ratio @1 :Float64;
  active @2 :Bool;
  label @3 :Text;
}

const defaultMetrics :Metrics = ();
