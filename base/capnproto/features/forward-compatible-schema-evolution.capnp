@0xc5392f4bd2f73514;

# Version 1 reader knows only ordinal @0.
struct UserProfileV1 {
  name @0 :Text;
}

# Version 2 appends ordinal @1; v1 readers skip unknown trailing pointer slots
# safely using the struct pointer's encoded word counts.
struct UserProfileV2 {
  name @0 :Text;
  role @1 :Text = "guest";
}

interface ProfileEvolution {
  decodeWithV1 @0 (encoded :Data) -> (profile :UserProfileV1);
}

const v2Profile :UserProfileV2 = (name = "Ada", role = "admin");
const v1Decoded :UserProfileV1 = (name = "Ada");
