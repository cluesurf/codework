-- Uses purescript-aff (`Effect.Aff`, `Control.Parallel`) for scoped cancellation.
module StructuredCancellation (runScope, main) where

import Prelude

import Control.Monad.Error.Class (throwError)
import Control.Parallel (parSequence_)
import Data.Either (isLeft)
import Effect (Effect)
import Effect.Aff (Aff, Milliseconds(..), bracket, delay, error, launchAff_, try)
import Effect.Class (liftEffect)
import Effect.Console (log)
import Effect.Ref (Ref)
import Effect.Ref as Ref

fastFail :: Boolean -> Aff Unit
fastFail shouldFail =
  if shouldFail then throwError (error "fast task failed") else pure unit

slowWorker :: Ref Boolean -> Aff Unit
slowWorker cancelledRef =
  bracket
    (pure unit)
    (\_ -> liftEffect (Ref.write true cancelledRef))
    (\_ -> delay (Milliseconds 500.0))

runScope :: Boolean -> Aff { failed :: Boolean, cancelled :: Boolean }
runScope failFast = do
  cancelledRef <- liftEffect (Ref.new false)
  outcome <- try (parSequence_ [ fastFail failFast, slowWorker cancelledRef ])
  cancelled <- liftEffect (Ref.read cancelledRef)
  pure { failed: isLeft outcome, cancelled }

main :: Effect Unit
main = launchAff_ do
  report <- runScope true
  liftEffect (log ("failed=" <> show report.failed <> " cancelled=" <> show report.cancelled))
