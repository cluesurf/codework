module NestedBlockComments

activeValue : Int
activeValue =
  {- outer block comment disabling an old calculation
     {- inner nested block comment: 100 + 200 -}
     still inside the outer comment: 999
  -}
  42
