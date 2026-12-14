
//STATIC FUNCTION
class counter_class;

    static int count = 0;

    static function int counter();
        count++;
        return count;
    endfunction

endclass

module static_function;

    initial begin
        $display("Count = %0d", counter_class::counter());
        $display("Count = %0d", counter_class::counter());
        $display("Count = %0d", counter_class::counter());

    end

endmodule

//OUTPUT
// Count = 1
// Count = 2
// Count = 3





//FUNCTION STATIC

module function_static_example;

    function static int counter();

        int count = 0;

        count++;
        return count;

    endfunction

    initial begin

        $display("Count = %0d", counter());
        $display("Count = %0d", counter());
        $display("Count = %0d", counter());

    end

endmodule


//OUTPUT
// Count = 1
// Count = 2
// Count = 3
