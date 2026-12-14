{ name: "Ada", role: "member", active: true } as $profile
| ($profile | .role = "admin") as $promoted
| { originalRole: $profile.role, promoted: $promoted }
