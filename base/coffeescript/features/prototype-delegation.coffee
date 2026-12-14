vehicle =
  wheels: 4
  describe: -> "#{@wheels} wheels"

bike = Object.create vehicle
bike.wheels = 2
console.log vehicle.describe(), bike.describe()
