export const address = `Line 1
Line 2`

export const lines = address.split('\n')

export function AddressBlock() {
  return <pre data-lines={lines.length}>{address}</pre>
}
