export function pickLabel(flag) {
  if (flag) {
    var label = 'ready'
  }
  return label
}

export function FlagStatus({ flag }) {
  return <span>{pickLabel(flag) ?? 'pending'}</span>
}
