" Package metadata in abapGit (.abapgit.xml) or abapPM (abap.json):
"   { "name": "hello-demo", "version": "1.0.0", "dependencies": {} }
" Pull and activate objects into SAP or build locally with: npx abaplint
CLASS zcl_hello_demo DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS package_name
      RETURNING VALUE(rv_name) TYPE string.
ENDCLASS.

CLASS zcl_hello_demo IMPLEMENTATION.
  METHOD package_name.
    rv_name = `hello-demo`.
  ENDMETHOD.
ENDCLASS.
