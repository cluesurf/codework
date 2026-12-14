-- The `as Text` import qualifier embeds a file's text directly at load time.
let rawVersion
    : Text
    = ./version.txt as Text ? "1.4.0\n"

let embeddedVersion
    : Text
    = Text/replace "\n" "" rawVersion

let _ = assert : Text/replace "\n" "" "1.4.0\n" === "1.4.0"

in  { rawVersion, embeddedVersion }
