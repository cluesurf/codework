CLASS lcl_animal DEFINITION.
  PUBLIC SECTION.
    METHODS sound RETURNING VALUE(rv_sound) TYPE string.
ENDCLASS.

CLASS lcl_animal IMPLEMENTATION.
  METHOD sound.
    rv_sound = `...`.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_dog DEFINITION INHERITING FROM lcl_animal FINAL.
  PUBLIC SECTION.
    METHODS sound REDEFINITION.
ENDCLASS.

CLASS lcl_dog IMPLEMENTATION.
  METHOD sound.
    rv_sound = `woof`.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_cat DEFINITION INHERITING FROM lcl_animal FINAL.
  PUBLIC SECTION.
    METHODS sound REDEFINITION.
ENDCLASS.

CLASS lcl_cat IMPLEMENTATION.
  METHOD sound.
    rv_sound = `meow`.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_virtual_demo DEFINITION FINAL.
  PUBLIC SECTION.
    TYPES ty_animals TYPE STANDARD TABLE OF REF TO lcl_animal WITH EMPTY KEY.

    CLASS-METHODS collect_sounds
      RETURNING VALUE(rt_sounds) TYPE string_table.
ENDCLASS.

CLASS lcl_virtual_demo IMPLEMENTATION.
  METHOD collect_sounds.
    DATA(lt_animals) = VALUE ty_animals( ( NEW lcl_dog( ) ) ( NEW lcl_cat( ) ) ).
    rt_sounds = VALUE string_table( FOR lo_animal IN lt_animals ( lo_animal->sound( ) ) ).
  ENDMETHOD.
ENDCLASS.
