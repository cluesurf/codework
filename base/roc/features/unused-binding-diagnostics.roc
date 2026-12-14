module [compute_area]

compute_area : I64, I64 -> I64
compute_area = |width, height|
    # Leaving `extra = width + height` unused triggers a Roc compiler warning;
    # prefixing with `_` explicitly discards the value cleanly.
    _extra = width + height
    width * height

expect compute_area(6, 7) == 42
