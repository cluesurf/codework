module CallByValue exposing (addTenLocally, samples)


addTenLocally : Int -> Int
addTenLocally amount =
    let
        updated =
            amount + 10
    in
    updated


samples : ( ( Int, Int ), ( Int, Int ) )
samples =
    let
        price =
            50

        zeroPrice =
            0
    in
    ( ( addTenLocally price, price )
    , ( addTenLocally zeroPrice, zeroPrice )
    )
