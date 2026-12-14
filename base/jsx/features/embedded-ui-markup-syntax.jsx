export function UserBadge(name, active) {
  const className = active ? 'badge' : 'badge inactive'
  return (
    <div className={className}>
      <span>{name}</span>
    </div>
  )
}
