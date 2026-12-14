module Main where

import Code
import Data.Char (isAlpha, isAlphaNum, isDigit)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)

isIdentStart :: Char -> Bool
isIdentStart ch = isAlpha ch || ch == '_'

isIdentContinue :: Char -> Bool
isIdentContinue ch = isAlphaNum ch || ch == '_'

tokenize :: String -> Either String [Token]
tokenize [] = Right []
tokenize (ch : rest)
  | ch == ' ' || ch == '\t' || ch == '\r' || ch == '\n' = tokenize rest
  | ch == '#' = tokenize (dropWhile (/= '\n') rest)
  | ch == '(' = (TokLParen :) <$> tokenize rest
  | ch == ')' = (TokRParen :) <$> tokenize rest
  | ch == '+' = (TokPlus :) <$> tokenize rest
  | ch == '*' = (TokStar :) <$> tokenize rest
  | ch == '/' = (TokSlash :) <$> tokenize rest
  | ch == '-' =
      case rest of
        (nextChar : _) | isDigit nextChar -> lexNumber ('-' : rest)
        _ -> (TokMinus :) <$> tokenize rest
  | isDigit ch = lexNumber (ch : rest)
  | isIdentStart ch =
      let (ident, remaining) = span isIdentContinue (ch : rest)
          token = case ident of
            "let" -> TokLet
            "call" -> TokCall
            "neg" -> TokNeg
            _ -> TokIdent ident
      in (token :) <$> tokenize remaining
  | otherwise = Left ("unexpected character: " ++ [ch])

lexNumber :: String -> Either String [Token]
lexNumber input =
  let (sign, afterSign) =
        case input of
          ('-' : tailChars) -> ("-", tailChars)
          _ -> ("", input)
      (intPart, afterInt) = span isDigit afterSign
  in if null intPart
       then Left "expected digits"
       else case afterInt of
         ('.' : afterDot) ->
           let (fracPart, remaining) = span isDigit afterDot
           in if null fracPart
                then Left "expected fraction digits"
                else (TokNumber (read (sign ++ intPart ++ "." ++ fracPart)) :) <$> tokenize remaining
         _ -> (TokNumber (read (sign ++ intPart)) :) <$> tokenize afterInt

parseSource :: String -> Either String Expression
parseSource source = tokenize source >>= parseProgram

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
        [ "42"
        , "-3.14"
        , "letter"
        , "(neg 7.5)"
        , "(+ 1 (* 2 3))"
        , "(let x 10 (let y (+ x 5) (/ y 3)))"
        , "(call clamp (+ x 2) 0 100)"
        ]
      invalidCases =
        [ "()"
        , "(+ 1 2"
        , "(let 123 4 5)"
        , "(neg 1 2)"
        , "(call abs)"
        , "1 2"
        ]
  validResults <- mapM (checkCase True) validCases
  invalidResults <- mapM (checkCase False) invalidCases
  if and (validResults ++ invalidResults)
    then putStrLn ("status=pass parser=happy valid=" ++ show (length validCases) ++ " invalid=" ++ show (length invalidCases))
    else exitFailure
