module IndentStripping

import Data.String

poem : String
poem = """
  first
    second
  """

poemLines : List String
poemLines = lines poem

startsWithFirst : Bool
startsWithFirst = isPrefixOf "first" poem
