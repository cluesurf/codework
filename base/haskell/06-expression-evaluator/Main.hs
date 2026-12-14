{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Data.Char (isDigit, isSpace)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Printf (printf)
import Text.Read (readMaybe)

data BinOp = Add | Sub | Mul | Div

data Expr
  = Num !Double
  | Var !String
  | Neg !Expr
  | Bin !BinOp !Expr !Expr
  | Let !String !Expr !Expr
  | Call !String ![Expr]

data EvalError
  = SyntaxError
  | UnboundVariable
  | UnknownFunction
  | ArityMismatch
  | DivisionByZero

errorTag :: EvalError -> String
errorTag SyntaxError = "syntax_error"
errorTag UnboundVariable = "unbound_variable"
errorTag UnknownFunction = "unknown_function"
errorTag ArityMismatch = "arity_mismatch"
errorTag DivisionByZero = "division_by_zero"

trim :: String -> String
trim = dropWhile isSpace . reverse . dropWhile isSpace . reverse

tokenize :: String -> [String]
tokenize [] = []
tokenize (c : cs)
  | isSpace c = tokenize cs
  | c == '(' || c == ')' = [c] : tokenize cs
  | otherwise =
      let (tok, rest) = span (\ch -> not (isSpace ch) && ch /= '(' && ch /= ')') (c : cs)
      in tok : tokenize rest

isIdent :: String -> Bool
isIdent [] = False
isIdent (c : cs) =
  (isAsciiLetter c || c == '_') && all (\ch -> isAsciiLetter ch || isDigit ch || ch == '_') cs
  where
    isAsciiLetter ch = (ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z')

isNumber :: String -> Bool
isNumber tok =
  let s = case tok of
        ('-' : xs) -> xs
        _ -> tok
  in case s of
       [] -> False
       _ -> case break (== '.') s of
         (intPart, []) -> not (null intPart) && all isAsciiDigit intPart
         (intPart, '.' : fracPart) ->
           not (null intPart)
             && not (null fracPart)
             && all isAsciiDigit intPart
             && all isAsciiDigit fracPart
         _ -> False
  where
    isAsciiDigit ch = ch >= '0' && ch <= '9'

parseList :: [String] -> Either EvalError ([Expr], [String])
parseList [] = Left SyntaxError
parseList (")" : rest) = Right ([], rest)
parseList toks = do
  (e, rest1) <- parseExpr toks
  (es, rest2) <- parseList rest1
  Right (e : es, rest2)

parseExpr :: [String] -> Either EvalError (Expr, [String])
parseExpr [] = Left SyntaxError
parseExpr (")" : _) = Left SyntaxError
parseExpr ("(" : rest) = case rest of
  [] -> Left SyntaxError
  (")" : _) -> Left SyntaxError
  ("let" : name : afterName) ->
    if not (isIdent name)
      then Left SyntaxError
      else do
        (valExpr, rest1) <- parseExpr afterName
        (bodyExpr, rest2) <- parseExpr rest1
        case rest2 of
          (")" : rest3) -> Right (Let name valExpr bodyExpr, rest3)
          _ -> Left SyntaxError
  ("let" : _) -> Left SyntaxError
  ("call" : name : afterName) ->
    if not (isIdent name)
      then Left SyntaxError
      else do
        (args, rest1) <- parseList afterName
        Right (Call name args, rest1)
  ("call" : _) -> Left SyntaxError
  (headTok : afterHead)
    | headTok `elem` ["neg", "+", "-", "*", "/"] -> do
        (args, rest1) <- parseList afterHead
        case headTok of
          "neg" -> case args of
            [a] -> Right (Neg a, rest1)
            _ -> Left ArityMismatch
          _ -> case args of
            [a, b] ->
              let op = case headTok of
                    "+" -> Add
                    "-" -> Sub
                    "*" -> Mul
                    _ -> Div
              in Right (Bin op a b, rest1)
            _ -> Left ArityMismatch
    | otherwise -> Left SyntaxError
parseExpr (tok : rest)
  | isNumber tok = case readMaybe tok of
      Just v -> Right (Num v, rest)
      Nothing -> Left SyntaxError
  | isIdent tok = Right (Var tok, rest)
  | otherwise = Left SyntaxError

parseLine :: String -> Either EvalError Expr
parseLine line = do
  (expr, rest) <- parseExpr (tokenize line)
  if null rest
    then Right expr
    else Left SyntaxError

isFinite :: Double -> Bool
isFinite x = not (isNaN x || isInfinite x)

evalExpr :: [(String, Double)] -> Expr -> Either EvalError Double
evalExpr _ (Num v) = Right v
evalExpr env (Var name) = case lookup name env of
  Just v -> Right v
  Nothing -> Left UnboundVariable
evalExpr env (Neg inner) = do
  v <- evalExpr env inner
  let out = -v
  if isFinite out then Right out else Left DivisionByZero
evalExpr env (Bin op lExpr rExpr) = do
  l <- evalExpr env lExpr
  r <- evalExpr env rExpr
  out <- case op of
    Add -> Right (l + r)
    Sub -> Right (l - r)
    Mul -> Right (l * r)
    Div -> if r == 0.0 then Left DivisionByZero else Right (l / r)
  if isFinite out then Right out else Left DivisionByZero
evalExpr env (Let name valExpr bodyExpr) = do
  v <- evalExpr env valExpr
  evalExpr ((name, v) : env) bodyExpr
evalExpr env (Call name args) = do
  expected <- case name of
    "abs" -> Right 1
    "min" -> Right 2
    "max" -> Right 2
    "pow" -> Right 2
    "clamp" -> Right 3
    _ -> Left UnknownFunction
  if length args /= expected
    then Left ArityMismatch
    else do
      vals <- mapM (evalExpr env) args
      let out = case (name, vals) of
            ("abs", [x]) -> abs x
            ("min", [a, b]) -> min a b
            ("max", [a, b]) -> max a b
            ("pow", [a, b]) -> a ** b
            ("clamp", [x, lo, hi]) -> min (max x lo) hi
            _ -> 0.0
      if isFinite out then Right out else Left DivisionByZero

cleanZero :: Double -> Double
cleanZero x
  | abs x < 1e-12 = 0.0
  | x < 0.0 && x > -0.5e-6 = 0.0
  | otherwise = x

processLine :: String -> IO ()
processLine raw =
  let line = trim raw
  in if null line || head line == '#'
       then return ()
       else case parseLine line >>= evalExpr [] of
         Right val -> printf "ok %.6f\n" (cleanZero val)
         Left err -> putStrLn ("error " ++ errorTag err)

main :: IO ()
main = do
  args <- getArgs
  filePath <- case args of
    (p : _) -> return p
    [] -> do
      hPutStrLn stderr "Usage: program <input_file>"
      exitFailure
  content <- readFile filePath
  mapM_ processLine (lines content)
