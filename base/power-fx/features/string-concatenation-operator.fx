// The & operator joins text directly without overloading numeric addition (+)
fullName =
    With(
        {
            first: "Ada",
            last: "Lovelace"
        },
        first & " " & last
    ); // "Ada Lovelace"

versionTag = "v" & "2"; // "v2"
