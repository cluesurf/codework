-- Transpile typed Agda directly into readable JavaScript (ES6 module):
--   agda --js --js-es6 SourceToSourceTranspilation.agda
-- Produces `jAgda.SourceToSourceTranspilation.js` runnable on Node.js.
module SourceToSourceTranspilation where

open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

greet : String → String
greet name = "Hello, " ++ name ++ "!"

example : String
example = greet "Ada"

checkExample : example ≡ "Hello, Ada!"
checkExample = refl
