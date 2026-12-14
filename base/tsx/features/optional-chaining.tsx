export interface UserProfile {
  readonly profile?: {
    readonly city?: string;
  };
}

export function cityOf(user: UserProfile): string {
  return user.profile?.city ?? "unknown";
}

console.log(cityOf({ profile: { city: "Berkeley" } }));
console.log(cityOf({}));
