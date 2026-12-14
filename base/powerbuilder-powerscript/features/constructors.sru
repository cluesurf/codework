global type n_rectangle from nonvisualobject
end type

type variables
long il_width, il_height, il_area
end variables

public subroutine of_construct (long al_width, long al_height) throws runtimeerror;
IF al_width <= 0 OR al_height <= 0 THEN
    runtimeerror le_err
    le_err = CREATE runtimeerror
    le_err.SetMessage("dimensions must be positive")
    THROW le_err
END IF
il_width = al_width
il_height = al_height
il_area = al_width * al_height
end subroutine
