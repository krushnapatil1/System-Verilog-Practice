// - Shape is a virtual class.
// - area() is a pure virtual function.
// - There is no function body in the parent class.
// The parent class only tells the child classes that they must implement area().

// PARENT CLASS
virtual class Shape;

    pure virtual function void area();

endclass


// CHILD CLASS 1
class Circle extends Shape;

    function void area();
        $display("Area of Circle = 3.14 * r * r");
    endfunction

endclass


// CHILD CLASS 2
class Rectangle extends Shape;

    function void area();
        $display("Area of Rectangle = length * breadth");
    endfunction

endclass


// TESTBENCH
module pure_virtual_example;

    Circle c;
    Rectangle r;

    initial begin

        c = new();
        r = new();

        c.area();
        r.area();

    end

endmodule
