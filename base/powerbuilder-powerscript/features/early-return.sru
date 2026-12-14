public function long of_first_even (long al_nums[]);
long ll_i

FOR ll_i = 1 TO UpperBound(al_nums)
    IF Mod(al_nums[ll_i], 2) = 0 THEN
        RETURN al_nums[ll_i]
    END IF
NEXT
RETURN -1
end function
