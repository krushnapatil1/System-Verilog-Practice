// module function_example;

//     function int add_numbers(input int a, input int b);

//         add_numbers = a + b;

//     endfunction

//     int result;

//     initial begin
        
//         result = add_numbers(10, 20);

//         $display("Result = %0d", result);

//         $finish;

//     end

// endmodule



module function_void;

    function void display_data(input int a, input int b);

        $display("A = %0d", a);
        $display("B = %0d", b);
        $display("Sum = %0d", a + b);

    endfunction

    initial begin
        
        display_data(10, 50);

        $finish;
        
    end

endmodule