module TypeDirectedDotShorthand

namespace Status
  public export
  data Status = Ready | Busy

namespace JobState
  public export
  data JobState = Ready | Failed

describe : Status -> String
describe Ready = "ready"
describe Busy = "busy"

-- Expected type Status resolves Ready without qualifying Status.Ready.
currentLabel : String
currentLabel = describe Ready
