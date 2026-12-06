// //PASS BY VALUE
// module example;

//     function void change_value(input int a);

//         a = 100;
//         $display("Inside Function: a = %0d", a);

//     endfunction

//     initial begin
        
//         int x = 10;
//         change_value(x);
//         $display("Outside Function: a = %0d", a);

//     end

// endmodule


// //PASS BY REFERENCE
module example2;

    function automatic void change_value(ref int a);        //In SystemVerilog, a function or task that uses a ref argument must be declared automatic.

        // $display("a = %0d", a);

        a = 100;
        // $display("a = %0d", a);
    endfunction

    initial begin

        int x;
        change_value(x);
        $display("x = %0d", x);

    end

endmodule


// //PASS BY POSITION
// module example3;

//     function int add(input int a, input int b);

//         return a + b;

//     endfunction

//     initial begin
        
//         add(10, 20);

//     end

// endmodule

// //PASS BY NAMES
// module example4;

//     function int subtract(input int a, input int b);
//         return a - b;
//     endfunction

//     initial begin
//         $display("Result = %0d", subtract(.b(20), .a(60)));
//     end
// endmodule
