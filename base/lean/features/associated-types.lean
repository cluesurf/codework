class Container (C : Type) (Item : outParam Type) where
  get : C → Item

structure IntBox where
  value : Int

instance : Container IntBox Int where
  get box := box.value

def extracted : Int :=
  Container.get (IntBox.mk 42)
