function Format-Greeting {
    param(
        [string]$Name,
        [string]$Punctuation = '!'
    )

    return "Hello, ${Name}${Punctuation}"
}

Format-Greeting 'Ada'
Format-Greeting 'Ada' '?'
