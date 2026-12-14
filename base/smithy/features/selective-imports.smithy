$version: "2.0"

namespace example.app

use example.stats#Min
use example.stats#Max

// Only Min and Max are imported; referencing Abs fails name resolution
service StatsConsumer {
    version: "2026-01-01"
    operations: [Min, Max]
}
