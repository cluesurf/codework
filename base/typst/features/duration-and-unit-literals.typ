// Typst has built-in length/angle unit literals and typed durations.
#let margin = 2cm + 5mm
#let timeout = duration(minutes: 2) + duration(seconds: 30)

#let total-seconds = int(timeout.seconds())
#let total-millis = total-seconds * 1000

#assert.eq(margin, 25mm)
#assert.eq(total-seconds, 150)
#assert.eq(total-millis, 150000)
