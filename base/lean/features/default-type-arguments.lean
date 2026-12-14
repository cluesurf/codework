structure Container (α : Type := String) where
  value : α

def defaultContainer : Container :=
  { value := "ready" }

def intContainer : Container Int :=
  { value := 42 }

def defaultValue : String := defaultContainer.value
def overriddenValue : Int := intContainer.value
