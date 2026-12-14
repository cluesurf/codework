type UserProfile = {
  city: string?
}

type User = {
  profile: UserProfile?
}

param user User = {}

output city string = user.?profile.?city ?? 'unknown'
