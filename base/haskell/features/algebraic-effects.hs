{-# LANGUAGE DataKinds, FlexibleContexts, GADTs, KindSignatures #-}
{-# LANGUAGE LambdaCase, TypeFamilies, TypeOperators #-}
module AlgebraicEffects (Ask (..), askName, greet, runAsk) where

import Effectful (Dispatch (Dynamic), DispatchOf, Eff, Effect, runPureEff, (:>))
import Effectful.Dispatch.Dynamic (interpret, send)

data Ask :: Effect where
  Ask :: Ask m String

type instance DispatchOf Ask = 'Dynamic

askName :: Ask :> es => Eff es String
askName = send Ask

greet :: Ask :> es => Eff es String
greet = do
  target <- askName
  pure ("Hello, " ++ target ++ "!")

runAsk :: String -> Eff (Ask : es) a -> Eff es a
runAsk value = interpret $ \_ -> \case
  Ask -> pure value

main :: IO ()
main = putStrLn (runPureEff (runAsk "Ada" greet))
