{-# LANGUAGE TemplateHaskell #-}
module ProceduralMacros (makeGetters) where

import Data.Char (toUpper)
import Language.Haskell.TH

-- Splice into a module defining data Point = Point { x :: Int, y :: Int }:
--   $(makeGetters ''Point)
-- Emits getX and getY so getX (Point 3 8) == 3 and getY (Point 3 8) == 8.
makeGetters :: Name -> Q [Dec]
makeGetters typeName = do
  info <- reify typeName
  case info of
    TyConI (DataD _ _ _ _ [RecC _ fields] _) ->
      pure [FunD (getterName field) [Clause [] (NormalB (VarE field)) []] | (field, _, _) <- fields]
    _ -> fail "makeGetters expects a single-constructor record type"
  where
    getterName field =
      case nameBase field of
        first : rest -> mkName ("get" ++ toUpper first : rest)
        [] -> mkName "get"
