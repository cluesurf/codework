-- Uses purescript-aff (`Effect.Aff`, `Effect.Aff.AVar`) for cooperative fibers.
module Fibers (runTwoStepFiber, main) where

import Prelude

import Effect (Effect)
import Effect.Aff (Aff, forkAff, joinFiber, launchAff_)
import Effect.Aff.AVar as AVar
import Effect.Class (liftEffect)
import Effect.Console (logShow)

runTwoStepFiber :: Aff (Array String)
runTwoStepFiber = do
  resumeVar <- AVar.empty
  yieldVar <- AVar.empty
  fiber <- forkAff do
    AVar.take resumeVar
    AVar.put "step1" yieldVar
    AVar.take resumeVar
    AVar.put "step2" yieldVar
  AVar.put unit resumeVar
  first <- AVar.take yieldVar
  AVar.put unit resumeVar
  second <- AVar.take yieldVar
  joinFiber fiber
  pure [ first, second ]

main :: Effect Unit
main = launchAff_ do
  steps <- runTwoStepFiber
  liftEffect (logShow steps)
