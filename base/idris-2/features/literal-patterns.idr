module LiteralPatterns

httpLabel : Int -> String
httpLabel 200 = "ok"
httpLabel 404 = "not_found"
httpLabel 500 = "server_error"
httpLabel _ = "other"

okText : String
okText = httpLabel 200

missingText : String
missingText = httpLabel 404

otherText : String
otherText = httpLabel 418
