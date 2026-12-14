type Identifier = int | string

func formatId(id Identifier) string =>
  empty(intersection([take(string(id), 1)], ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']))
    ? '@${id}'
    : '#${id}'

output numericLabel string = formatId(42)
output handleLabel string = formatId('ada')
