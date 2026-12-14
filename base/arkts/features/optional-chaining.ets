export interface Profile {
  city?: string;
}

export interface User {
  profile?: Profile;
}

export function cityOf(user: User): string {
  return user.profile?.city ?? "unknown";
}

const ada: User = { profile: { city: "Berkeley" } };
const empty: User = {};

console.log(cityOf(ada));
console.log(cityOf(empty));
