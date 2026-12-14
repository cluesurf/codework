// Backslash-parenthesis interpolation \(expr) embeds expressions inside string literals.
#FormatStatus: {
	name:        string
	unreadCount: int
	message:     "Hello, \(name) (\(unreadCount) unread)"
}

status: (#FormatStatus & {name: "Ada", unreadCount: 3}).message // "Hello, Ada (3 unread)"
