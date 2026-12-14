let landing: datetime = 1969-07-20
let parts = ($landing | date to-record)
let fields = [$parts.year, $parts.month, $parts.day]
let next_day = ($landing + 1day | format date "%Y-%m-%d")

print $fields
print $next_day
