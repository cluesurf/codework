pairResult :: (Int, String)
pairResult =
  let identity x = x
   in (identity 42, identity "ok")

main :: IO ()
main = print pairResult
