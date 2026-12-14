module ImportAliases where

open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

module JsonParser where
  parse : String → String
  parse _ = "json_ok"

module TomlParser where
  parse : String → String
  parse _ = "toml_ok"

open JsonParser using () renaming (parse to parseJson)
open TomlParser using () renaming (parse to parseToml)

jsonResult : parseJson "{}" ≡ "json_ok"
jsonResult = refl

tomlResult : parseToml "a = 1" ≡ "toml_ok"
tomlResult = refl
