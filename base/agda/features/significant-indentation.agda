module SignificantIndentation where

open import Data.Integer using (ℤ; +_; -[1+_]; -_)
open import Data.Nat using (zero; suc)
open import Data.String using (String)

classifySign : ℤ → String
classifySign n = label n
  where
    label : ℤ → String
    label (+ zero)      = "zero"
    label (+ (suc _))   = "positive"
    label (-[1+ _ ])    = "negative"

positiveSample : String
positiveSample = classifySign (+ 5)

zeroSample : String
zeroSample = classifySign (+ 0)

negativeSample : String
negativeSample = classifySign (- (+ 2))
