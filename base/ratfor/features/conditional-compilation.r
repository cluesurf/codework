define(UNIX_TARGET, 1)

character function platformSep()
ifdef(`WINDOWS_TARGET',
  platformSep = char(92),
  platformSep = '/'
)
return
end
