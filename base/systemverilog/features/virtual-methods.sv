module virtual_methods;
    class Animal;
        virtual function string sound();
            return "silent";
        endfunction
    endclass

    class Dog extends Animal;
        virtual function string sound();
            return "woof";
        endfunction
    endclass

    class Cat extends Animal;
        virtual function string sound();
            return "meow";
        endfunction
    endclass

    initial begin
        automatic Dog dog = new();
        automatic Cat cat = new();
        automatic Animal animals[$] = '{dog, cat};
        foreach (animals[index]) begin
            $display("%s", animals[index].sound());
        end
    end
endmodule
