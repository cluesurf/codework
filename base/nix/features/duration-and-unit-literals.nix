# Represent typed durations as structured unit records to avoid raw-unit mixing.
let
  minutes = n: { milliseconds = n * 60000; };
  seconds = n: { milliseconds = n * 1000; };
  addDuration = a: b: { milliseconds = a.milliseconds + b.milliseconds; };
  toMillis = duration: duration.milliseconds;
  toSeconds = duration: duration.milliseconds / 1000;
  timeout = addDuration (minutes 2) (seconds 30);
in
assert toMillis timeout == 150000;
assert toSeconds timeout == 150;
{
  inherit timeout;
  millis = toMillis timeout;
  totalSeconds = toSeconds timeout;
}
