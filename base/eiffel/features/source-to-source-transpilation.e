-- EiffelStudio transpiles Eiffel classes to portable C source via: ec -finalize
class GREETER
create
    make
feature
    greet (name: STRING): STRING
        do
            Result := "Hello, " + name + "!"
        end

    make
        do
            print (greet ("Ada") + "%N")
        end
end
