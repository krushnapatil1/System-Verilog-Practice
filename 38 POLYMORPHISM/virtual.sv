//WITH VIRTUAL KEYWORD

// PARENT CLASS
class parent;

    virtual function void display();
        $display("This is Parent Class");
    endfunction

endclass


// CHILD CLASS
class child extends parent;

    function void display();
        $display("This is Child Class");
    endfunction

endclass


// TEST MODULE
module test;

    parent p1;
    child c1;

    initial begin

        c1 = new();

        p1 = c1;  // Parent handle points to child object

        p1.display();

    end

endmodule




//WITHOUT VIRTUAL KEYWORD
class parent;

    function void display();
        $display("Parent Class");
    endfunction

endclass


class child extends parent;

    function void display();
        $display("Child Class");
    endfunction

endclass


module test;

    parent p1;
    child c1;

    initial begin

        c1 = new();
        p1 = c1;

        p1.display();

    end

endmodule