module ErrorPropagation

import Data.String

parsePort : String -> Either String Int
parsePort raw =
  case parseInteger raw of
    Just port => Right port
    Nothing => Left "invalid port"

checkPrivileged : Int -> Either String Int
checkPrivileged port =
  if port < 1024
    then Left "privileged port"
    else Right port

openPort : String -> Either String Int
openPort raw = do
  port <- parsePort raw
  checkPrivileged port

allowedPort : Either String Int
allowedPort = openPort "8080"

blockedPort : Either String Int
blockedPort = openPort "80"
