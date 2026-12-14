vim9script

def FormatStatus(name: string, unreadCount: number): string
    return $'Hello, {name} ({unreadCount} unread)'
enddef

echo FormatStatus('Ada', 3)
