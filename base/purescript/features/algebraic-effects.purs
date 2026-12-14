-- Uses purescript-run (`Run`) for extensible algebraic effects and handlers.
module AlgebraicEffects (Ask(..), ASK, ask, greet, handleAsk, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)
import Run (Run, extract, interpret, lift, on, send)
import Type.Proxy (Proxy(..))
import Type.Row (type (+))

data Ask a = Ask (String -> a)

derive instance Functor Ask

type ASK r = ( ask :: Ask | r )

_ask :: Proxy "ask"
_ask = Proxy

ask :: forall r. Run (ASK + r) String
ask = lift _ask (Ask identity)

greet :: forall r. Run (ASK + r) String
greet = do
  name <- ask
  pure ("Hello, " <> name <> "!")

handleAsk :: forall r a. String -> Run (ASK + r) a -> Run r a
handleAsk answer = interpret (on _ask (\(Ask resume) -> pure (resume answer)) send)

main :: Effect Unit
main = log (extract (handleAsk "Ada" greet))
