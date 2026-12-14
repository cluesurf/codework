# Unreachable intermediate sequences are reclaimed while returned chains survive
Def buildChain = [~"head", [~"middle", ~"tail"]]
Def buildOrphans = [~"orphanA", ~"orphanB"]
Def keepReachable = 1 o [buildChain, buildOrphans]

keepReachable : <>
