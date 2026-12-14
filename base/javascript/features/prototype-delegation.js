const vehicle = {
  wheels: 4,
  describe() {
    return `${this.wheels} wheels`
  },
}

const bike = Object.create(vehicle)
bike.wheels = 2

console.log(bike.describe())
console.log(vehicle.describe())
