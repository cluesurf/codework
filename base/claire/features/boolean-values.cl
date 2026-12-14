[main() : void ->
  let isReady:boolean := true,
      hasError:boolean := false,
      canRun := isReady and not(hasError),
      blocked := not(isReady) or hasError in
    printf("canRun=~A blocked=~A\n", canRun, blocked)]
