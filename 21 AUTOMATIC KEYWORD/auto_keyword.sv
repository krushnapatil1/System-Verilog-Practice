module automatic_example;

//WITHOUT AUTOMATIC
function int normal_function();

    static int count = 0;
    count = count + 1;
    return count;

endfunction    

//WITH AUTOMATIC
function automatic int automatic_function();    //Automatic means that each call of function or task gets its own seprate copy of its local variable.

    int count = 0;
    count = count + 1;
    return count;

endfunction

//IF WE DECLARE COUNT DECLARE COUNT OUTSIDE FUNCTIONS THEN COUNT BECOMES A MODULE LEVEL VARIABLE NOT A LOCAL VARIABLE OF EITHER FUNCTION.
initial begin
    
    $display("Without Automatic");
    $display("Call 1 = %0d", normal_function());
    $display("Call 2 = %0d", normal_function());
    $display("Call 3 = %0d", normal_function());


    $display("With Automatic");
    $display("Call 1 = %0d", automatic_function());
    $display("Call 2 = %0d", automatic_function());
    $display("Call 3 = %0d", automatic_function());

    $finish;
end

endmodule


//DEFAULT ARGUMENTS
//Here b = 10 is default argumnet
// function int add (input int a, input int b = 10);

//     $display("Result = %0d ", add(5));
    
// endfunction