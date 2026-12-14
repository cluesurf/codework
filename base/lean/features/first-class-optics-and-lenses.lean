structure Lens (S A : Type) where
  get : S → A
  set : A → S → S

def Lens.comp (outer : Lens S A) (inner : Lens A B) : Lens S B where
  get s := inner.get (outer.get s)
  set b s := outer.set (inner.set b (outer.get s)) s

structure Address where
  zipCode : String

structure Company where
  name : String
  address : Address

def companyAddress : Lens Company Address :=
  { get := fun c => c.address, set := fun a c => { c with address := a } }

def addressZip : Lens Address String :=
  { get := fun a => a.zipCode, set := fun z a => { a with zipCode := z } }

def companyAddressZip : Lens Company String :=
  companyAddress.comp addressZip

def company : Company := { name := "Acme", address := { zipCode := "94704" } }
def updated : Company := companyAddressZip.set "94720" company
def zips : String × String := (companyAddressZip.get company, companyAddressZip.get updated)
