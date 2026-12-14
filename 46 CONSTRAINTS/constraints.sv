//SIMPLE CONSTRAINTS
class simple_cons;

    rand int data;

    constraint c1 {
        data inside{[50:100]};
    }

endclass

module tb;

    simple_cons s1;

    initial begin
        s1 = new();

        repeat(10) begin

            if(s1.randomize())begin
                $display("Data = %0d", s1.data);

            end
            else begin
                $display("Randomization Failed");
            end

        end


    end

endmodule


//RANGE CONSTRAINTS
class range_cons;

    rand int data;

    constraint c1 {
        data >= 20;
        data <= 100;
    }

endclass

module tb;

    range_cons r;

    initial begin
        r = new();

        repeat(5) begin
            r.randomize();
            $display("Data = %0d", r.data);
        end
    end

endmodule


//MULTIPLE CONSTRAINTS
class multiple_cons;

    rand int data;

    constraint c1 {
        data >= 1;
        data <= 100;
        data != 50;
    }

endclass

module tb;

    multiple_cons m;

    initial begin
        m = new();

        repeat(5) begin
            m.randomize();
            $display("Data = %0d", m.data);
        end
    end

endmodule


//INSIDE CONSTRAINTS
class inside_cons;

    rand int data;

    constraint c1 {
        data inside {10, 20, 30, 40, 50};
    }

endclass

module tb;

    inside_cons i;

    initial begin
        i = new();

        repeat(5) begin
            i.randomize();
            $display("Data = %0d", i.data);
        end
    end

endmodule



//OUTSIDE CONSTRAINTS
class outside_cons;

    rand int data;

    constraint c1 {
        !(data inside {[10:50]});
    }

endclass

module tb;

    outside_cons o;

    initial begin
        o = new();

        repeat(5) begin
            o.randomize();
            $display("Data = %0d", o.data);
        end
    end

endmodule



//INPLICATION CONSTRAINTS
class implication_cons;

    rand bit [3:0] mode;
    rand bit [7:0] data;

    constraint c1 {
        mode == 1 -> data inside {[10:50]};
    }

endclass

module tb;

    implication_cons i;

    initial begin
        i = new();

        repeat(5) begin
            i.randomize();
            $display("Mode = %0d, Data = %0d",
                     i.mode, i.data);
        end
    end

endmodule


//IF ELSE CONSTRAINTS
class if_else_cons;

    rand bit mode;
    rand int data;

    constraint c1 {
        if (mode == 1)
            data inside {[50:100]};
        else
            data inside {[1:49]};
    }

endclass

module tb;

    if_else_cons i;

    initial begin
        i = new();

        repeat(5) begin
            i.randomize();
            $display("Mode = %0d, Data = %0d",
                     i.mode, i.data);
        end
    end

endmodule


//UNIQUE CONSTRAINTS
class unique_cons;

    rand bit [3:0] a, b, c, d;

    constraint c1 {
        unique {a, b, c, d};
    }

endclass

module tb;

    unique_cons u;

    initial begin
        u = new();

        repeat(5) begin
            u.randomize();

            $display("a=%0d b=%0d c=%0d d=%0d",
                     u.a, u.b, u.c, u.d);
        end
    end

endmodule