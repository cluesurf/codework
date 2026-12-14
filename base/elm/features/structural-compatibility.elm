module StructuralCompatibility exposing (Product, printLabel, sample)


type alias Product =
    { label : String
    , price : Int
    }


printLabel : { a | label : String } -> String
printLabel item =
    "Label is " ++ item.label


tea : Product
tea =
    { label = "Tea", price = 5 }


sample : String
sample =
    printLabel tea
