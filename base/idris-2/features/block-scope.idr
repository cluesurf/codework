module BlockScope

blockScopeDemo : (Int, Int)
blockScopeDemo =
  let totalCount = 10
      innerTotal =
        let totalCount = 25
        in totalCount
  in (innerTotal, totalCount)
