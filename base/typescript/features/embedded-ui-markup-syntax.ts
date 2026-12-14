// Compiled with TypeScript JSX support ("jsx": "react-jsx" in tsconfig.json)
interface BadgeProps {
  name: string
  active: boolean
}

export function UserBadge({ name, active }: BadgeProps) {
  return <div className={active ? 'badge active' : 'badge'}><span>{name}</span></div>
}
