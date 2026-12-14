
//EXAMPLE 1
class parent;

    int a;

    function new(int x);
        a = x;
        $display("The value of a is %0d", a);
    endfunction

endclass

class child extends parent;

    int b;

    function new(int x, int y);
        super.new(x);
        b = y;
        $display("The value of b is %0d", b);
    endfunction

endclass

module tb;

    child c1;

    initial begin
        c1 = new(25,30);
    end

endmodule



//EXAMPLE 2
//SIMPLE EXAMPLE USING SUPER

// PARENT CLASS
class parent;

    int a;

    function void display();
        $display("This is Parent Class");
    endfunction

endclass


// CHILD CLASS
class child extends parent;

    function void show();
        super.display();  // Calling parent class method
        $display("This is Child Class");
    endfunction

endclass


// MODULE
module test;

    child c1;

    initial begin
        c1 = new();

        c1.show();
    end

endmodule



//EXAMPLE 3
//SUPER WITH CONSTRUCTOR

class parent;

    function new();
        $display("Parent Constructor");
    endfunction

endclass


class child extends parent;

    function new();

        super.new();  // Calling parent constructor

        $display("Child Constructor");

    endfunction

endclass


module test;

    child c1;

    initial begin
        c1 = new();
    end

endmodule