
//INTERFACE BLOCK
interface data_interface;

    logic clk;
    logic reset;
    logic valid;
    logic [7:0] data_in;
    logic [7:0] data_out;

endinterface

//DUT BLOCK
module dut (data_interface intf);

    always_ff @( posedge intf.clk ) begin

        if(intf.reset)
            intf.data_out <= 8'b0;
        else if (intf.valid)
            intf.data_out <= intf.data_in;
        
    end

endmodule


//TESTBENCH CODE
module tb;

    data_interface intf();
    dut d1 (intf);

    initial begin

        intf.clk = 0;
        intf.reset = 1;
        intf.valid = 0;
        intf.data_in = 0;

        #10;
        intf.reset = 0;
        
        #10;
        intf.valid = 1;
        intf.data_in = 8'hA5;

        #10;
        intf.valid = 0;

        #20;
        $finish;

    end

    //CLOCK GENERATION
    always #5 intf.clk = ~intf.clk;

     // MONITOR
    initial begin
        $monitor("Time=%0t reset=%b valid=%b data_in=%h data_out=%h", $time, intf.reset, intf.valid, intf.data_in, intf.data_out);
    end

endmodule