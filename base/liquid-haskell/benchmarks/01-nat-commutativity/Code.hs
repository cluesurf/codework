{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module Code where

data Unary = Zero | Succ Unary
  deriving (Eq, Show)

{-@ reflect addUnary @-}
addUnary :: Unary -> Unary -> Unary
addUnary Zero b = b
addUnary (Succ p) b = Succ (addUnary p b)

{-@ addZeroLeft :: a:Unary -> { addUnary Zero a == a } @-}
addZeroLeft :: Unary -> ()
addZeroLeft _ = ()

{-@ addZeroRight :: a:Unary -> { addUnary a Zero == a } @-}
addZeroRight :: Unary -> ()
addZeroRight Zero = ()
addZeroRight (Succ p) = addZeroRight p

{-@ addSuccRight :: a:Unary -> b:Unary -> { addUnary a (Succ b) == Succ (addUnary a b) } @-}
addSuccRight :: Unary -> Unary -> ()
addSuccRight Zero _ = ()
addSuccRight (Succ p) b = addSuccRight p b

{-@ addCommutativity :: a:Unary -> b:Unary -> { addUnary a b == addUnary b a } @-}
addCommutativity :: Unary -> Unary -> ()
addCommutativity Zero b = addZeroRight b
addCommutativity (Succ p) b =
  case addCommutativity p b of
    () -> addSuccRight b p
