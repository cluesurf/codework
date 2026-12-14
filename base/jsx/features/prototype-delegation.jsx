export const vehicle = {
  wheels: 4,
  describe() {
    return `${this.wheels} wheels`
  },
}

export const bike = Object.create(vehicle)
bike.wheels = 2

export function TransportSummary() {
  return <span>{`${bike.describe()} vs ${vehicle.describe()}`}</span>
}
