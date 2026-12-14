/ K4/K9 support typed time literals (HH:MM:SS.mmm) with millisecond precision.
twoMinutes:00:02:00.000
thirtySeconds:00:00:30.000
timeout:twoMinutes+thirtySeconds

totalMillis:`i$timeout          / 150000
totalSeconds:_(`i$timeout)%1000 / 150
(totalMillis;totalSeconds)
