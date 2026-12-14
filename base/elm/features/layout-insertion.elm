module LayoutInsertion exposing (rectArea, sample)


rectArea : () -> Int
rectArea () =
    let
        width =
            4

        height =
            5
    in
    width * height


sample : Int
sample =
    rectArea ()
