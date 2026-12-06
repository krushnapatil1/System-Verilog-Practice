class Animal;

    int age;
    function void eat();
        $display("Animal is Eating");
    endfunction

endclass

class Dog extends Animal;

    function void bark();
        $display("Dog is Barking");
    endfunction

endclass

module tb;

    Dog d1;
    initial begin
        
        d1 = new();
        d1.age = 5;
        $display("The age of dog is %0d", d1.age);

        d1.eat();
        d1.bark();

    end

endmodule