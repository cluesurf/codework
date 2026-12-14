-- Pure modules have no IO effect, clock, or filesystem primitives at all.
let normalizeName
    : Text -> Text
    = \(raw : Text) ->
        let trimmed = Text/replace " " "" raw
        in  Text/replace "A" "a" trimmed

let _ = assert : normalizeName " Ada " === "ada"

in  normalizeName
