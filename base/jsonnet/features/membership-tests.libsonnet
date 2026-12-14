// `in` tests field membership in an object; `std.member` checks array elements.
local allowedRoleSet = {
  admin: true,
  editor: true,
  viewer: true,
};

local allowedRoles = ['admin', 'editor', 'viewer'];

local isAllowedRole(role) = role in allowedRoleSet;

{
  editorAllowed: isAllowedRole('editor'),               // true
  guestAllowed: isAllowedRole('guest'),                 // false
  editorInList: std.member(allowedRoles, 'editor'),     // true
}
