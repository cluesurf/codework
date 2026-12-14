module Main where

import Prelude

import Data.Array (drop, index, length, snoc)
import Data.Char (toCharCode)
import Data.Either (Either(..))
import Data.Foldable (all, for_)
import Data.List (List(..))
import Data.List as List
import Data.Map as Map
import Data.Maybe (Maybe(..), fromMaybe)
import Data.Number (abs, isFinite, pow)
import Data.Number as Number
import Data.Number.Format (fixed, toStringWith)
import Data.String (Pattern(..), split, trim)
import Data.String.CodeUnits (fromCharArray, take, toCharArray)
import Data.Traversable (traverse)
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log)
import Node.Encoding (Encoding(UTF8))
import Node.FS.Sync (readTextFile)
import Node.Process (argv, exit)

data BinOp
  = Add
  | Sub
  | Mul
  | Div

data Expr
  = Num Number
  | Var String
  | Neg Expr
  | Bin BinOp Expr Expr
  | Let String Expr Expr
  | Call String (Array Expr)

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

isWsChar :: Char -> Boolean
isWsChar ch = ch == ' ' || ch == '\t' || ch == '\n' || ch == '\r' || ch == '\x000b' || ch == '\x000c'

tokenize :: String -> Array String
tokenize line = List.toUnfoldable (List.reverse (go 0 Nil))
  where
  chars = toCharArray line
  len = length chars

  readWord :: Int -> List Char -> Tuple String Int
  readWord i acc
    | i >= len = Tuple (fromCharArray (List.toUnfoldable (List.reverse acc))) i
    | otherwise =
        let ch = fromMaybe ' ' (index chars i)
        in
          if isWsChar ch || ch == '(' || ch == ')' then
            Tuple (fromCharArray (List.toUnfoldable (List.reverse acc))) i
          else
            readWord (i + 1) (Cons ch acc)

  go :: Int -> List String -> List String
  go i acc
    | i >= len = acc
    | otherwise =
        let ch = fromMaybe ' ' (index chars i)
        in
          if isWsChar ch then
            go (i + 1) acc
          else if ch == '(' then
            go (i + 1) (Cons "(" acc)
          else if ch == ')' then
            go (i + 1) (Cons ")" acc)
          else
            let Tuple tok nextI = readWord i Nil
            in go nextI (Cons tok acc)

isDigitCode :: Int -> Boolean
isDigitCode c = c >= 48 && c <= 57

isIdentStartCode :: Int -> Boolean
isIdentStartCode c = (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || c == 95

isIdent :: String -> Boolean
isIdent tok = case toCharArray tok of
  [] -> false
  chars ->
    let
      first = toCharCode (fromMaybe ' ' (index chars 0))
      rest = drop 1 chars
    in
      isIdentStartCode first && all (\ch -> let c = toCharCode ch in isIdentStartCode c || isDigitCode c) rest

isNumberToken :: String -> Boolean
isNumberToken tok =
  let
    chars = toCharArray tok
    body = case index chars 0 of
      Just '-' -> drop 1 chars
      _ -> chars
  in
    case splitDot body of
      Nothing -> false
      Just { intPart, fracPart } ->
        length intPart > 0
          && all (isDigitCode <<< toCharCode) intPart
          && case fracPart of
            Nothing -> true
            Just fp -> length fp > 0 && all (isDigitCode <<< toCharCode) fp
  where
  splitDot :: Array Char -> Maybe { intPart :: Array Char, fracPart :: Maybe (Array Char) }
  splitDot chars = go 0 Nil
    where
    len = length chars

    go :: Int -> List Char -> Maybe { intPart :: Array Char, fracPart :: Maybe (Array Char) }
    go i acc
      | i >= len = Just { intPart: List.toUnfoldable (List.reverse acc), fracPart: Nothing }
      | otherwise =
          let ch = fromMaybe ' ' (index chars i)
          in
            if ch == '.' then
              let rest = drop (i + 1) chars
              in
                if all (_ /= '.') rest then
                  Just { intPart: List.toUnfoldable (List.reverse acc), fracPart: Just rest }
                else
                  Nothing
            else
              go (i + 1) (Cons ch acc)

type ParseResult a = Either EvalError { value :: a, next :: Int }

parseProgram :: Array String -> Either EvalError Expr
parseProgram tokens = do
  res <- parseExpr 0
  if res.next == length tokens then
    Right res.value
  else
    Left SyntaxError
  where
  len = length tokens

  parseExpr :: Int -> ParseResult Expr
  parseExpr pos =
    case index tokens pos of
      Nothing -> Left SyntaxError
      Just ")" -> Left SyntaxError
      Just "(" -> parseList (pos + 1)
      Just tok ->
        if isNumberToken tok then
          case Number.fromString tok of
            Just n -> Right { value: Num n, next: pos + 1 }
            Nothing -> Left SyntaxError
        else if isIdent tok then
          Right { value: Var tok, next: pos + 1 }
        else
          Left SyntaxError

  parseList :: Int -> ParseResult Expr
  parseList pos =
    case index tokens pos of
      Nothing -> Left SyntaxError
      Just ")" -> Left SyntaxError
      Just "let" -> parseLet (pos + 1)
      Just "call" -> parseCall (pos + 1)
      Just "neg" -> do
        res <- parseExprList (pos + 1) []
        case res.value of
          [ arg ] -> Right { value: Neg arg, next: res.next }
          _ -> Left ArityMismatch
      Just "+" -> parseBin Add (pos + 1)
      Just "-" -> parseBin Sub (pos + 1)
      Just "*" -> parseBin Mul (pos + 1)
      Just "/" -> parseBin Div (pos + 1)
      Just _ -> Left SyntaxError

  parseLet :: Int -> ParseResult Expr
  parseLet pos =
    case index tokens pos of
      Nothing -> Left SyntaxError
      Just name ->
        if not (isIdent name) then
          Left SyntaxError
        else do
          valRes <- parseExpr (pos + 1)
          bodyRes <- parseExpr valRes.next
          case index tokens bodyRes.next of
            Just ")" -> Right { value: Let name valRes.value bodyRes.value, next: bodyRes.next + 1 }
            _ -> Left SyntaxError

  parseCall :: Int -> ParseResult Expr
  parseCall pos =
    case index tokens pos of
      Nothing -> Left SyntaxError
      Just fnName ->
        if not (isIdent fnName) then
          Left SyntaxError
        else do
          argsRes <- parseExprList (pos + 1) []
          Right { value: Call fnName argsRes.value, next: argsRes.next }

  parseBin :: BinOp -> Int -> ParseResult Expr
  parseBin op pos = do
    res <- parseExprList pos []
    case res.value of
      [ l, r ] -> Right { value: Bin op l r, next: res.next }
      _ -> Left ArityMismatch

  parseExprList :: Int -> Array Expr -> ParseResult (Array Expr)
  parseExprList pos acc =
    case index tokens pos of
      Nothing -> Left SyntaxError
      Just ")" -> Right { value: acc, next: pos + 1 }
      Just _ -> do
        res <- parseExpr pos
        parseExprList res.next (snoc acc res.value)

evalExpr :: Map.Map String Number -> Expr -> Either EvalError Number
evalExpr _ (Num v) = Right v
evalExpr env (Var name) =
  case Map.lookup name env of
    Just v -> Right v
    Nothing -> Left UnboundVariable
evalExpr env (Neg expr) = do
  v <- evalExpr env expr
  let out = negate v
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
  val <- evalExpr env valExpr
  evalExpr (Map.insert name val env) bodyExpr
evalExpr env (Call fnName argExprs) = do
  expectedArity <- case fnName of
    "abs" -> Right 1
    "min" -> Right 2
    "max" -> Right 2
    "pow" -> Right 2
    "clamp" -> Right 3
    _ -> Left UnknownFunction
  if length argExprs /= expectedArity then
    Left ArityMismatch
  else do
    vals <- traverse (evalExpr env) argExprs
    out <- case fnName, vals of
      "abs", [ x ] -> Right (abs x)
      "min", [ a, b ] -> Right (min a b)
      "max", [ a, b ] -> Right (max a b)
      "pow", [ a, b ] -> Right (pow a b)
      "clamp", [ x, lo, hi ] -> Right (min (max x lo) hi)
      _, _ -> Left ArityMismatch
    if isFinite out then Right out else Left DivisionByZero

formatResult :: Either EvalError Number -> String
formatResult (Left err) = "error " <> errorTag err
formatResult (Right val) =
  let normalized = if abs val < 1.0e-12 then 0.0 else val
  in "ok " <> toStringWith (fixed 6) normalized

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  case index args 0 of
    Nothing -> do
      log "Usage: Main.purs <input_file>"
      exit 1
    Just inputPath -> do
      content <- readTextFile UTF8 inputPath
      let lines = split (Pattern "\n") content
      for_ lines \raw -> do
        let line = trim raw
        when (line /= "" && take 1 line /= "#") do
          let
            tokens = tokenize line
            outcome = parseProgram tokens >>= evalExpr Map.empty
          log (formatResult outcome)
