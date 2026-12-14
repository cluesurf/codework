{$mode objfpc}{$H+}
program MembershipTests;

type
  TRole = (rlAdmin, rlEditor, rlViewer, rlGuest);
  TRoleSet = set of TRole;

const
  AllowedRoles: TRoleSet = [rlAdmin, rlEditor, rlViewer];

function IsAllowedRole(Role: TRole): Boolean;
begin
  Result := Role in AllowedRoles;
end;

begin
  WriteLn(IsAllowedRole(rlEditor));
  WriteLn(IsAllowedRole(rlGuest));
end.
