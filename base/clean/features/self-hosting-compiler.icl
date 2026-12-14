module BootstrapCheck

import StdEnv

// Clean's compiler (cocl) is written in Clean and bootstraps to a fixpoint
:: StageBinary = { stage :: Int, digest :: String }

fixpointReached :: StageBinary StageBinary -> Bool
fixpointReached stage2 stage3 = stage2.digest == stage3.digest

Start :: Bool
Start =
    let
        stage2 = { stage = 2, digest = "cocl-bc-fixpoint" }
        stage3 = { stage = 3, digest = "cocl-bc-fixpoint" }
    in
        fixpointReached stage2 stage3
