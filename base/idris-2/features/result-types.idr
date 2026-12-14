module ResultTypes

import Data.String

parsePort : String -> Either String Int
parsePort text =
  case parseInteger text of
    Nothing => Left "invalid port"
    Just port =>
      if port >= 1 && port <= 65535
        then Right port
        else Left "out of range"
