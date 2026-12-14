proc fcmp outlib=work.funcs.scan;
    function first_even(nums[*]);
        do i = 1 to dim(nums);
            if mod(nums[i], 2) = 0 then return(nums[i]);
        end;
        return(-1);
    endsub;
run;
