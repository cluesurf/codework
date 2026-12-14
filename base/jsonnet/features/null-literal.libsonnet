local nickname = null;

local displayName(value) =
  if value == null then 'guest' else value;

{
  fromNull: displayName(nickname),   // "guest"
  fromName: displayName('Ada'),      // "Ada"
  emptyNotNull: '' == null,          // false
  zeroNotNull: 0 == null,            // false
}
