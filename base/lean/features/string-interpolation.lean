def formatStatus (name : String) (unreadCount : Nat) : String :=
  s!"Hello, {name} ({unreadCount} unread)"

def status : String :=
  formatStatus "Ada" 3
