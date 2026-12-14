module NominalCompatibility exposing (Account(..), Customer(..), closeAccount, sample)


type Account
    = Account Int


type Customer
    = Customer Int


closeAccount : Account -> String
closeAccount (Account identifier) =
    "closed-" ++ String.fromInt identifier


sample : String
sample =
    closeAccount (Account 1)


-- Calling `closeAccount (Customer 1)` is rejected at compile time.
