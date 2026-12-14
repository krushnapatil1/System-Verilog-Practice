// Virtual parent class
virtual class Animal;

    int age;

    function void display();
        $display("Animal age = %0d", age);
    endfunction

endclass


// Child class 1
class Dog extends Animal;

    function void bark();
        $display("Dog is barking");
    endfunction

endclass


// Child class 2
class Cat extends Animal;

    function void meow();
        $display("Cat is meowing");
    endfunction

endclass


module virtual_class_example;

    // Here, Animal is a virtual class.
    // You cannot create its object directly.
    // Animal a;
    // a = new();  // Compilation error

    Dog d;
    Cat c;

    initial begin

        d = new();
        c = new();

        d.age = 5;
        c.age = 3;

        d.display();
        d.bark();

        c.display();
        c.meow();

    end

endmodule