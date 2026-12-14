Set allowedRoles / admin, editor, viewer /;
Scalar editorOk, guestOk;
editorOk = allowedRoles('editor');
guestOk  = allowedRoles('guest');
Display editorOk, guestOk;
