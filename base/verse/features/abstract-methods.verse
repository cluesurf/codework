shape := class<abstract>:
    Area() : float

    Summary() : string =
        "area={Area()}"

rectangle := class(shape):
    Width : float
    Height : float

    Area<override>() : float =
        Width * Height

RunAbstractMethods() : string =
    # Instantiating shape{} directly is rejected at compile time.
    Rect := rectangle{Width := 4.0, Height := 5.0}
    Rect.Summary()
