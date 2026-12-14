|| Underscore wildcards discard unwanted tuple elements without binding names
middle :: (*, **, ***) -> **
middle (_, y, _) = y

second_item :: num
second_item = middle ("Ada", 42, True)
