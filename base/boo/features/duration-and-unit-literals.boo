def toMilliseconds(duration as timespan) as long:
    return cast(long, duration.TotalMilliseconds)

def toSeconds(duration as timespan) as long:
    return cast(long, duration.TotalSeconds)

# Boo parses ms, s, m, h, and d suffixes natively into System.TimeSpan values.
timeout = 2m + 30s
print(toMilliseconds(timeout))  # 150000
print(toSeconds(timeout))       # 150
