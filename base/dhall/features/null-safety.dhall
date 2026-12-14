-- Optional values require explicit elimination via merge before use.
let CityCode = < BKY | ZZZ >

let findCity
    : CityCode -> Optional Text
    = \(code : CityCode) ->
        merge { BKY = Some "Berkeley", ZZZ = None Text } code

let cityOrUnknown
    : CityCode -> Text
    = \(code : CityCode) ->
        merge { Some = \(city : Text) -> city, None = "unknown" } (findCity code)

let _ = assert : cityOrUnknown CityCode.BKY === "Berkeley"

let _ = assert : cityOrUnknown CityCode.ZZZ === "unknown"

in  { CityCode, findCity, cityOrUnknown }
