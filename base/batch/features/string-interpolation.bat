@echo off
call :formatStatus Ada 3
exit /b 0

:formatStatus
set "name=%~1"
set "unreadCount=%~2"
echo Hello, %name% (%unreadCount% unread)
goto :eof
