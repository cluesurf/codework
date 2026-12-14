interface CheckpointStore {
  steps: Map<string, string>
}

function chargeAndShip(orderId: number, store: CheckpointStore, onCharge: () => void): string {
  const chargeKey = `${orderId}:charge`
  const charged = store.steps.get(chargeKey) ?? (() => {
    onCharge()
    store.steps.set(chargeKey, 'charged')
    return 'charged'
  })()
  const shipped = store.steps.get(`${orderId}:ship`) ?? 'shipped'
  store.steps.set(`${orderId}:ship`, shipped)
  return `${charged}->${shipped}`
}

const store: CheckpointStore = { steps: new Map() }
let charges = 0
chargeAndShip(101, store, () => { charges += 1 })
const status = chargeAndShip(101, store, () => { charges += 1 })
console.log({ charges, status })
