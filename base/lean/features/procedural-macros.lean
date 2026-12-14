import Lean

structure Point where
  x : Int
  y : Int

elab "make_getters " structId:ident : command => do
  let env ← Lean.getEnv
  let structName ← Lean.Elab.Command.liftCoreM (Lean.Elab.realizeGlobalConstNoOverloadWithInfo structId)
  for field in Lean.getStructureFields env structName do
    let getterName := Lean.mkIdent (structName ++ Lean.Name.mkSimple s!"get{field.toString.capitalize}")
    let fieldId := Lean.mkIdent field
    let cmd ← `(def $getterName (self : $structId) := self.$fieldId)
    Lean.Elab.Command.elabCommand cmd

make_getters Point

def sample : Point := { x := 3, y := 8 }
def xValue : Int := sample.getX
def yValue : Int := sample.getY

#guard xValue == 3 && yValue == 8
