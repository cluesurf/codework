export function cityOf(user) {
  return user?.profile?.city ?? 'unknown'
}

export function UserLocation({ user }) {
  return <span>{cityOf(user)}</span>
}
