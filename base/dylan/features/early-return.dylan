define function first-even (nums :: <sequence>) => (result :: <integer>)
  block (return)
    for (n in nums)
      if (even?(n))
        return(n);
      end if;
    end for;
    -1
  end block
end function;

first-even(#[3, 5, 8, 10]); // 8
first-even(#[1, 3, 5]);     // -1
