param nickname string? = null

func displayName(nick string?) string => nick == null ? 'guest' : nick

output guestLabel string = displayName(nickname)
output userLabel string = displayName('Ada')
