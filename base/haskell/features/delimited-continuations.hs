{-# LANGUAGE MagicHash, UnboxedTuples #-}
module DelimitedContinuations (PromptTag, newPromptTag, prompt, control0, demo) where

import GHC.Exts (PromptTag#, control0#, newPromptTag#, prompt#)
import GHC.IO (IO (..))

data PromptTag a = PromptTag (PromptTag# a)

newPromptTag :: IO (PromptTag a)
newPromptTag = IO $ \s -> case newPromptTag# s of (# s', tag #) -> (# s', PromptTag tag #)

prompt :: PromptTag a -> IO a -> IO a
prompt (PromptTag tag) (IO action) = IO (prompt# tag action)

control0 :: PromptTag a -> ((IO b -> IO a) -> IO a) -> IO b
control0 (PromptTag tag) handler = IO (control0# tag (\k -> unIO (handler (\m -> IO (k (unIO m))))))
  where unIO (IO f) = f

demo :: IO Int
demo = do
  tag <- newPromptTag
  prompt tag $ do
    value <- control0 tag $ \resume ->
      (+) <$> prompt tag (resume (pure 3)) <*> prompt tag (resume (pure 5))
    pure (10 + value)

main :: IO ()
main = demo >>= print
