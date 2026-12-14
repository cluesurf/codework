def dynamic_sequence():
    slot = 10
    numeric_result = slot + 5
    slot = "ten"
    text_length = len(slot)
    return [numeric_result, text_length]


print(dynamic_sequence())
