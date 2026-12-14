module code {
  var flag1: bool
  var flag2: bool
  var turn: int
  var pc1: str
  var pc2: str

  action init = all {
    flag1' = false,
    flag2' = false,
    turn' = 1,
    pc1' = "idle",
    pc2' = "idle",
  }

  action request1 = all {
    pc1 == "idle",
    flag1' = true,
    turn' = 2,
    pc1' = "wait",
    flag2' = flag2,
    pc2' = pc2,
  }

  action enter1 = all {
    pc1 == "wait",
    not(flag2) or turn == 1,
    pc1' = "cs",
    flag1' = flag1,
    flag2' = flag2,
    turn' = turn,
    pc2' = pc2,
  }

  action exit1 = all {
    pc1 == "cs",
    flag1' = false,
    pc1' = "idle",
    flag2' = flag2,
    turn' = turn,
    pc2' = pc2,
  }

  action request2 = all {
    pc2 == "idle",
    flag2' = true,
    turn' = 1,
    pc2' = "wait",
    flag1' = flag1,
    pc1' = pc1,
  }

  action enter2 = all {
    pc2 == "wait",
    not(flag1) or turn == 2,
    pc2' = "cs",
    flag1' = flag1,
    flag2' = flag2,
    turn' = turn,
    pc1' = pc1,
  }

  action exit2 = all {
    pc2 == "cs",
    flag2' = false,
    pc2' = "idle",
    flag1' = flag1,
    turn' = turn,
    pc1' = pc1,
  }

  action step = any {
    request1,
    enter1,
    exit1,
    request2,
    enter2,
    exit2,
  }

  val typeOK: bool =
    (turn == 1 or turn == 2) and
    Set("idle", "wait", "cs").contains(pc1) and
    Set("idle", "wait", "cs").contains(pc2)

  val mutualExclusion: bool =
    not(pc1 == "cs" and pc2 == "cs")
}
