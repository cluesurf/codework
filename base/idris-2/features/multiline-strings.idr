module MultilineStrings

import Data.String

address : String
address = """
  Line 1
  Line 2
  """

lineCount : Nat
lineCount = length (lines address)
