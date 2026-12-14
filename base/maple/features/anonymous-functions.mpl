# Arrow expressions create anonymous closures capturing outer local parameters.
MakeAdder := proc(step::numeric)
    return x -> x + step;
end proc:

add_five := MakeAdder(5):
print(add_five(7));       # 12
print(MakeAdder(10)(3));  # 13
