# Nested submodule exports are addressed independently without running during outer load.
MathTools := module()
    export Square, Test;
    Square := proc(x::numeric)
        return x * x;
    end proc;
    Test := module()
        export Run;
        Run := proc()
            ASSERT(Square(5) = 25, "Square(5) must equal 25");
            return "pass";
        end proc;
    end module;
end module:

print(MathTools:-Square(5));   # 25
print(MathTools:-Test:-Run()); # "pass"
