export interface UserBadgeProps {
  readonly name: string;
  readonly active: boolean;
}

export function UserBadge({ name, active }: UserBadgeProps) {
  return (
    <div className={active ? "badge" : "badge inactive"} data-active={active}>
      <span>{name}</span>
    </div>
  );
}

export const adaBadge = <UserBadge name="Ada" active={true} />;
