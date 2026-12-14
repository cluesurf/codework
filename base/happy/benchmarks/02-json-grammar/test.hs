module Main where

import Code
import Data.Char (isAlphaNum, isDigit, isHexDigit, ord)
import Data.List (stripPrefix)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)

tokenize :: String -> Either String [Token]
tokenize [] = Right []
tokenize input@(ch : rest)
  | ch == ' ' || ch == '\t' || ch == '\r' || ch == '\n' = tokenize rest
  | ch == '{' = (TokLBrace :) <$> tokenize rest
  | ch == '}' = (TokRBrace :) <$> tokenize rest
  | ch == '[' = (TokLBracket :) <$> tokenize rest
  | ch == ']' = (TokRBracket :) <$> tokenize rest
  | ch == ':' = (TokColon :) <$> tokenize rest
  | ch == ',' = (TokComma :) <$> tokenize rest
  | ch == '"' = do
      (text, remaining) <- lexString rest ""
      (TokString text :) <$> tokenize remaining
  | ch == '-' || isDigit ch = do
      (number, remaining) <- lexNumber input
      (TokNumber number :) <$> tokenize remaining
  | Just remaining <- matchKeyword "true" input = (TokTrue :) <$> tokenize remaining
  | Just remaining <- matchKeyword "false" input = (TokFalse :) <$> tokenize remaining
  | Just remaining <- matchKeyword "null" input = (TokNull :) <$> tokenize remaining
  | otherwise = Left ("unexpected token at: " ++ take 8 input)

matchKeyword :: String -> String -> Maybe String
matchKeyword keyword input =
  case stripPrefix keyword input of
    Just remaining@(nextChar : _) | isAlphaNum nextChar -> Nothing
    other -> other

lexString :: String -> String -> Either String (String, String)
lexString [] _ = Left "unterminated string"
lexString ('"' : rest) acc = Right (reverse acc, rest)
lexString ('\\' : escapeChar : rest) acc
  | escapeChar `elem` "\"\\/bfnrt" = lexString rest (escapeChar : '\\' : acc)
  | escapeChar == 'u' =
      let (hexDigits, remaining) = splitAt 4 rest
      in if length hexDigits == 4 && all isHexDigit hexDigits
           then lexString remaining (reverse hexDigits ++ "u\\" ++ acc)
           else Left "invalid unicode escape"
  | otherwise = Left ("invalid escape: \\" ++ [escapeChar])
lexString ['\\'] _ = Left "unterminated escape"
lexString (ch : rest) acc
  | ord ch < 0x20 = Left "unescaped control character"
  | otherwise = lexString rest (ch : acc)

lexNumber :: String -> Either String (Double, String)
lexNumber input = do
  let (sign, afterSign) =
        case input of
          ('-' : tailChars) -> ("-", tailChars)
          _ -> ("", input)
  (intPart, afterInt) <- case afterSign of
    ('0' : nextChar : _) | isDigit nextChar -> Left "leading zero"
    ('0' : remaining) -> Right ("0", remaining)
    (firstDigit : _) | firstDigit >= '1' && firstDigit <= '9' ->
      let (digits, remaining) = span isDigit afterSign
      in Right (digits, remaining)
    _ -> Left "invalid integer"
  (fracPart, afterFrac) <- case afterInt of
    ('.' : afterDot) ->
      let (digits, remaining) = span isDigit afterDot
      in if null digits
           then Left "missing fraction digits"
           else Right ('.' : digits, remaining)
    _ -> Right ("", afterInt)
  (expPart, remaining) <- case afterFrac of
    (marker : afterMarker) | marker == 'e' || marker == 'E' ->
      let (expSign, afterExpSign) =
            case afterMarker of
              ('+' : tailChars) -> ("+", tailChars)
              ('-' : tailChars) -> ("-", tailChars)
              _ -> ("", afterMarker)
          (digits, finalRest) = span isDigit afterExpSign
      in if null digits
           then Left "missing exponent digits"
           else Right (marker : expSign ++ digits, finalRest)
    _ -> Right ("", afterFrac)
  Right (read (sign ++ intPart ++ fracPart ++ expPart), remaining)

parseSource :: String -> Either String JsonValue
parseSource source = tokenize source >>= parseDocument

checkCase :: Bool -> String -> IO Bool
checkCase expectedValid source =
  case (expectedValid, parseSource source) of
    (True, Right _) -> pure True
    (False, Left _) -> pure True
    (True, Left err) -> do
      hPutStrLn stderr ("expected valid parse for [" ++ source ++ "]: " ++ err)
      pure False
    (False, Right ast) -> do
      hPutStrLn stderr ("expected invalid parse for [" ++ source ++ "], got: " ++ show ast)
      pure False

main :: IO ()
main = do
  let validCases =
        [ "{}"
        , "[]"
        , "\"hello\\n\\u0041\""
        , "{\"language\":\"rust\",\"version\":1,\"passed\":true,\"error\":null,\"timings\":[12.5,-0.25e+2,0]}"
        ]
      invalidCases =
        [ "{\"a\": 1,}"
        , "{a: 1}"
        , "[01]"
        , "\"\\x41\""
        , "[1, 2"
        , "true false"
        ]
  validResults <- mapM (checkCase True) validCases
  invalidResults <- mapM (checkCase False) invalidCases
  if and (validResults ++ invalidResults)
    then putStrLn ("status=pass parser=happy valid=" ++ show (length validCases) ++ " invalid=" ++ show (length invalidCases))
    else exitFailure
