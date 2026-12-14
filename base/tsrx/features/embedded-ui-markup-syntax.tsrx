export interface UserBadgeProps {
  name: string
  active: boolean
}

export function UserBadge({ name, active }: UserBadgeProps) @{
  <>
    <div class="badge" data-active={active}>
      <span>{name}</span>
    </div>
  </>
}
