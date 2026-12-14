// V2 appends optional tag 2; V1 readers skip unknown field tags safely
struct UserProfileV1 {
  1: required string name,
}

struct UserProfileV2 {
  1: required string name,
  2: optional string role = "admin",
}

const UserProfileV2 ADA_V2 = {
  "name": "Ada",
  "role": "admin",
}
