-- Interpolated Text expressions embed Text values via ${expr}.
let formatStatus
    : Text -> Natural -> Text
    = \(name : Text) ->
      \(unreadCount : Natural) ->
        "Hello, ${name} (${Natural/show unreadCount} unread)"

let _ = assert : formatStatus "Ada" 3 === "Hello, Ada (3 unread)"

in  formatStatus
