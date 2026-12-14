typeside Ty = literal { imports sql }

schema Qubit = literal : Ty {
  entities State
  attributes phase : State -> Varchar
}

mapping RotateZ = literal : Qubit -> Qubit {
  entities State -> State
  attributes phase -> phase
}

instance KetZero = literal : Qubit {
  generators q : State
  equations q.phase = "|0>"
}

instance Rotated = sigma RotateZ KetZero
instance Restored = delta RotateZ Rotated
