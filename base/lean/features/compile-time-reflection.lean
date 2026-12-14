import Lean

structure User where
  id : Int
  name : String

elab "fieldNames% " typeName:ident : term => do
  let env ← Lean.getEnv
  let fullName ← Lean.Elab.realizeGlobalConstNoOverloadWithInfo typeName
  let fields := Lean.getStructureFields env fullName
  let literals : Array (Lean.TSyntax `term) :=
    fields.map fun name => Lean.Syntax.mkStrLit name.toString
  Lean.Elab.Term.elabTerm (← `([ $literals,* ])) none

def userFieldNames : List String := fieldNames% User
def userFieldCount : Nat := userFieldNames.length

#guard userFieldNames == ["id", "name"]
#guard userFieldCount == 2
