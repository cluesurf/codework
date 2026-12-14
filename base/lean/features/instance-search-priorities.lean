class Format (α : Type) where
  format : α → String

instance (priority := low) : Format α where
  format _ := "generic"

instance (priority := high) : Format Int where
  format _ := "int"

def formatValue [Format α] (value : α) : String :=
  Format.format value

def intLabel : String := formatValue (42 : Int)
def boolLabel : String := formatValue true
