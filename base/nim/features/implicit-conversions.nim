type
  Meters = object
    value: int

converter toMeters(n: int): Meters =
  Meters(value: n)

proc walkDistance(d: Meters): string =
  $d.value & "m"

echo walkDistance(5)
echo walkDistance(Meters(12))
