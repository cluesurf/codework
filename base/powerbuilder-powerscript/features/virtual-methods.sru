global type n_animal from nonvisualobject
end type
public function string of_sound ();
RETURN "..."
end function

global type n_dog from n_animal
end type
public function string of_sound ();
RETURN "woof"
end function

global type n_cat from n_animal
end type
public function string of_sound ();
RETURN "meow"
end function

n_animal lnv_pets[]
lnv_pets[1] = CREATE n_dog
lnv_pets[2] = CREATE n_cat
string ls_sounds[] = {lnv_pets[1].of_sound(), lnv_pets[2].of_sound()}
