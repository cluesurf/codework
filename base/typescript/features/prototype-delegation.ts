const vehicle = {
  wheels: 4,
  describe(): string {
    return `${this.wheels} wheels`
  },
}

const bike: typeof vehicle = Object.create(vehicle)
bike.wheels = 2

console.log(bike.describe())
console.log(vehicle.describe())
