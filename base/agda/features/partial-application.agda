module PartialApplication where

open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

formatTag : String → String → String
formatTag prefix text = prefix ++ text

infoLog : String → String
infoLog = formatTag "[info] "

message : String
message = infoLog "ready"

checkMessage : message ≡ "[info] ready"
checkMessage = refl
