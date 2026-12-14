-- ISO-8601 calendar dates parse directly into native Date values.
let landing
    : Date
    = 1969-07-20

let nextDay
    : Date
    = 1969-07-21

let fields = { year = 1969, month = 7, day = 20 }

let _ = assert : Date/show landing === "1969-07-20"

let _ = assert : Date/show nextDay === "1969-07-21"

in  { landing, fields, nextDay }
