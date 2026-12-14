class soft_cons;

    rand int data;

    constraint c1 {
        soft data inside{[1:100]};
    }

endclass

module tb;

    soft_cons s1;

    initial begin
        s1 = new();

        repeat(10) begin

            s1.randomize() with {
                data inside{[200:5000]};
            };

            $display("Data = %0d", s1.data);
        end
    end

endmodule


//DISTRIBUTION CONSTRAINTS
class dist_cons;

    rand bit [1:0] data;

    constraint c1 {
        data dist {
            0 := 50,
            1 := 30,
            2 := 20
        };
    }

endclass

module tb;

    dist_cons d;

    initial begin
        d = new();

        repeat(10) begin
            d.randomize();
            $display("Data = %0d", d.data);
        end
    end

endmodule


//SOLVE BEFORE
class solve_cons;

    rand bit a;
    rand bit [1:0] b;

    constraint c1 {
        solve a before b;

        if (a == 1)
            b == 2;
        else
            b == 0;
    }

endclass

module tb;

    solve_cons s;

    initial begin
        s = new();

        repeat(5) begin
            s.randomize();
            $display("a=%0d b=%0d", s.a, s.b);
        end
    end

endmodule


//ARRAY CONSTRAINTS
class array_cons;

    rand int arr[5];

    constraint c1 {
        foreach(arr[i])
            arr[i] inside {[1:100]};
    }

endclass

module tb;

    array_cons a;

    initial begin
        a = new();

        repeat(3) begin
            a.randomize();

            foreach(a.arr[i])
                $display("arr[%0d] = %0d",
                         i, a.arr[i]);

            $display("----------------");
        end
    end

endmodule



//CONDITIONAL ARRAY CONTENT
class conditional_array;

    rand int arr[5];

    constraint c1 {
        foreach(arr[i]) {
            if (i % 2 == 0)
                arr[i] inside {[1:50]};
            else
                arr[i] inside {[51:100]};
        }
    }

endclass

module tb;

    conditional_array a;

    initial begin
        a = new();

        a.randomize();

        foreach(a.arr[i])
            $display("arr[%0d] = %0d",
                     i, a.arr[i]);
    end

endmodule