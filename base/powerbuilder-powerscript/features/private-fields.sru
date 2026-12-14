global type n_secret_counter from nonvisualobject
end type

type variables
private:
long il_count = 0
end variables

public function long of_next ();
il_count += 1
RETURN il_count
end function

// External callers invoke lnv_counter.of_next(); direct lnv_counter.il_count access fails
