function(formatStatus name unreadCount outVar)
  set(${outVar} "Hello, ${name} (${unreadCount} unread)" PARENT_SCOPE)
endfunction()

formatStatus("Ada" 3 banner)
message(STATUS "${banner}") # Hello, Ada (3 unread)
