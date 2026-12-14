module CompileTimeReflection

import Language.Reflection

%language ElabReflection

record User where
  constructor MkUser
  id : Int
  name : String

collectFields : TTImp -> List String
collectFields (IPi _ _ ExplicitArg (Just (UN (Basic field))) _ rest) =
  field :: collectFields rest
collectFields (IPi _ _ _ _ _ rest) = collectFields rest
collectFields _ = []

fieldNames : Name -> Elab (List String)
fieldNames typeName = do
  [ctor] <- getCons typeName
    | _ => fail "expected single-constructor record"
  [(_, ctorType)] <- getType ctor
    | _ => fail "constructor type missing"
  pure (collectFields ctorType)

userFields : List String
userFields = %runElab (fieldNames `{User})
