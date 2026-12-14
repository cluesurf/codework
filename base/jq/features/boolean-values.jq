true as $isReady
| false as $hasError
| {
    canProceed: ($isReady and ($hasError | not)),
    blocked: (($isReady | not) or $hasError),
    oneAsTruth: (if 1 then true else false end)
  }
