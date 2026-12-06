
interface data_if;

    logic [7:0] data;
    logic [7:0] result;

    // FUNCTION
    function automatic logic [7:0] add(input logic [7:0] a, input logic [7:0] b);
        return a + b;
    endfunction

    // TASK
    task automatic display_data(input logic [7:0] value);
        $display("Data = %0d", value);
    endtask

endinterface


module tb;

    data_if intf();

    initial begin

        // Calling function through interface
        intf.result = intf.add(10, 20);

        $display("Addition = %0d", intf.result);

        // Calling task through interface
        intf.display_data(50);

        intf.display_data(100);

        $finish;

    end

endmodule
