? formatStatus("Ada", 3)  && "Hello, Ada (3 unread)"

FUNCTION formatStatus(name, unreadCount)
  RETURN TEXTMERGE("Hello, <<name>> (<<unreadCount>> unread)")
ENDFUNC
