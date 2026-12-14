export const nickname = null

export function displayName(value) {
  return value === null ? 'guest' : value
}

export function ProfileName({ value = nickname }) {
  return <span>{displayName(value)}</span>
}
