Allowed(Color : string)<decides><transacts> : void =
    Color = "blue"

FindAllowedColor()<decides><transacts> : string =
    Colors := array{"red", "green", "blue"}
    # Failed candidates unwind cleanly and advance to the next choice.
    Matches := for (Choice : Colors, Allowed[Choice]):
        Choice
    Matches[0]

RunBacktracking() : string =
    FindAllowedColor[] or "none"
