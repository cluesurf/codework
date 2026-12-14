module Main

import Data.List
import Data.Maybe
import Data.String
import System
import System.File

data BinOp = OpAdd | OpSub | OpMul | OpDiv

data Expr
  = ENum Double
  | EVar String
  | ENeg Expr
  | EBin BinOp Expr Expr
  | ELet String Expr Expr
  | ECall String (List Expr)

data EvalError
  = SyntaxError
  | UnboundVariable
  | UnknownFunction
  | ArityMismatch
  | DivisionByZero

errorTag : EvalError -> String
errorTag SyntaxError = "syntax_error"
errorTag UnboundVariable = "unbound_variable"
errorTag UnknownFunction = "unknown_function"
errorTag ArityMismatch = "arity_mismatch"
errorTag DivisionByZero = "division_by_zero"

isWs : Char -> Bool
isWs c = c == ' ' || c == '\t' || c == '\n' || c == '\r'

isAsciiAlpha : Char -> Bool
isAsciiAlpha c = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z')

isAsciiDigit : Char -> Bool
isAsciiDigit c = c >= '0' && c <= '9'

isIdent : String -> Bool
isIdent s = case fastUnpack s of
  [] => False
  (c :: cs) => (isAsciiAlpha c || c == '_') && all (\ch => isAsciiAlpha ch || isAsciiDigit ch || ch == '_') cs

isNumberToken : String -> Bool
isNumberToken s =
  let chars = case fastUnpack s of
        ('-' :: xs) => xs
        xs => xs
  in case chars of
       [] => False
       _ => checkInt chars False
  where
    checkFrac : List Char -> Bool -> Bool
    checkFrac [] hasDigit = hasDigit
    checkFrac (c :: cs) hasDigit =
      if isAsciiDigit c then checkFrac cs True else False

    checkInt : List Char -> Bool -> Bool
    checkInt [] hasDigit = hasDigit
    checkInt ('.' :: cs) hasDigit = hasDigit && checkFrac cs False
    checkInt (c :: cs) hasDigit =
      if isAsciiDigit c then checkInt cs True else False

tokenize : String -> List String
tokenize s = go (fastUnpack s) [] []
  where
    flush : List Char -> List String -> List String
    flush [] acc = acc
    flush cur acc = fastPack (reverse cur) :: acc

    go : List Char -> List Char -> List String -> List String
    go [] cur acc = reverse (flush cur acc)
    go (c :: cs) cur acc =
      if isWs c
        then go cs [] (flush cur acc)
        else if c == '(' || c == ')'
          then go cs [] (fastPack [c] :: flush cur acc)
          else go cs (c :: cur) acc

mutual
  parseList : List String -> Either EvalError (List Expr, List String)
  parseList [] = Left SyntaxError
  parseList (")" :: rest) = Right ([], rest)
  parseList toks = do
    (e, rest1) <- parseExpr toks
    (es, rest2) <- parseList rest1
    Right (e :: es, rest2)

  parseExpr : List String -> Either EvalError (Expr, List String)
  parseExpr [] = Left SyntaxError
  parseExpr (")" :: _) = Left SyntaxError
  parseExpr ("(" :: rest) = case rest of
    [] => Left SyntaxError
    (")" :: _) => Left SyntaxError
    ("let" :: name :: afterName) =>
      if not (isIdent name)
        then Left SyntaxError
        else do
          (valExpr, rest1) <- parseExpr afterName
          (bodyExpr, rest2) <- parseExpr rest1
          case rest2 of
            (")" :: rest3) => Right (ELet name valExpr bodyExpr, rest3)
            _ => Left SyntaxError
    ("let" :: _) => Left SyntaxError
    ("call" :: name :: afterName) =>
      if not (isIdent name)
        then Left SyntaxError
        else do
          (args, rest1) <- parseList afterName
          Right (ECall name args, rest1)
    ("call" :: _) => Left SyntaxError
    (headTok :: afterHead) =>
      if headTok == "neg" || headTok == "+" || headTok == "-" || headTok == "*" || headTok == "/"
        then do
          (args, rest1) <- parseList afterHead
          case headTok of
            "neg" => case args of
              [a] => Right (ENeg a, rest1)
              _ => Left ArityMismatch
            _ => case args of
              [a, b] =>
                let op = case headTok of
                      "+" => OpAdd
                      "-" => OpSub
                      "*" => OpMul
                      _ => OpDiv
                in Right (EBin op a b, rest1)
              _ => Left ArityMismatch
        else Left SyntaxError
  parseExpr (tok :: rest) =
    if isNumberToken tok
      then case parseDouble tok of
        Just v => Right (ENum v, rest)
        Nothing => Left SyntaxError
      else if isIdent tok
        then Right (EVar tok, rest)
        else Left SyntaxError

parseLine : String -> Either EvalError Expr
parseLine line = do
  (expr, rest) <- parseExpr (tokenize line)
  if isNil rest
    then Right expr
    else Left SyntaxError

isFiniteDouble : Double -> Bool
isFiniteDouble x = x == x && (x - x) == 0.0

mutual
  evalList : List (String, Double) -> List Expr -> Either EvalError (List Double)
  evalList _ [] = Right []
  evalList env (e :: es) = do
    v <- evalExpr env e
    vs <- evalList env es
    Right (v :: vs)

  evalExpr : List (String, Double) -> Expr -> Either EvalError Double
  evalExpr _ (ENum v) = Right v
  evalExpr env (EVar name) = case lookup name env of
    Just v => Right v
    Nothing => Left UnboundVariable
  evalExpr env (ENeg inner) = do
    v <- evalExpr env inner
    let out = negate v
    if isFiniteDouble out then Right out else Left DivisionByZero
  evalExpr env (EBin op lExpr rExpr) = do
    l <- evalExpr env lExpr
    r <- evalExpr env rExpr
    out <- case op of
      OpAdd => Right (l + r)
      OpSub => Right (l - r)
      OpMul => Right (l * r)
      OpDiv => if r == 0.0 then Left DivisionByZero else Right (l / r)
    if isFiniteDouble out then Right out else Left DivisionByZero
  evalExpr env (ELet name valExpr bodyExpr) = do
    v <- evalExpr env valExpr
    evalExpr ((name, v) :: env) bodyExpr
  evalExpr env (ECall name args) = do
    expected <- case name of
      "abs" => Right 1
      "min" => Right 2
      "max" => Right 2
      "pow" => Right 2
      "clamp" => Right 3
      _ => Left UnknownFunction
    if cast {to=Int} (length args) /= expected
      then Left ArityMismatch
      else do
        vals <- evalList env args
        let out = case (name, vals) of
              ("abs", [x]) => abs x
              ("min", [a, b]) => min a b
              ("max", [a, b]) => max a b
              ("pow", [a, b]) => pow a b
              ("clamp", [x, lo, hi]) => min (max x lo) hi
              _ => 0.0
        if isFiniteDouble out then Right out else Left DivisionByZero

pow10Int : Int -> Integer
pow10Int n = go n 1
  where
    go : Int -> Integer -> Integer
    go k acc = if k <= 0 then acc else go (k - 1) (acc * 10)

padLeftZero : Int -> String -> String
padLeftZero width s =
  let len = cast {to=Int} (length s)
  in if len >= width
       then s
       else fastPack (replicate (cast {to=Nat} (width - len)) '0') ++ s

formatFixed : Int -> Double -> String
formatFixed decimals x =
  let scaleInt = pow10Int decimals
      scale = cast {to=Double} scaleInt
      clean = if abs x < 1.0e-12 then 0.0 else x
      neg = clean < 0.0
      absX = if neg then negate clean else clean
      scaled = cast {to=Integer} (floor (absX * scale + 0.5))
      intPart = scaled `div` scaleInt
      fracPart = scaled `mod` scaleInt
      sign = if neg && scaled /= 0 then "-" else ""
  in sign ++ show intPart ++ "." ++ padLeftZero decimals (show fracPart)

processLine : String -> IO ()
processLine raw =
  let line = trim raw
  in if line == "" || isPrefixOf "#" line
       then pure ()
       else case parseLine line >>= evalExpr [] of
         Right val => putStrLn ("ok " ++ formatFixed 6 val)
         Left err => putStrLn ("error " ++ errorTag err)

processLines : List String -> IO ()
processLines [] = pure ()
processLines (l :: ls) = do
  processLine l
  processLines ls

main : IO ()
main = do
  args <- getArgs
  (_ :: filePath :: _) <- pure args
    | _ => do
        putStrLn "Usage: program <input_file>"
        exitFailure
  Right content <- readFile filePath
    | Left err => do
        putStrLn ("Failed to read file: " ++ show err)
        exitFailure
  processLines (lines content)
