//INTERFACE
interface data_if;

    logic clk;
    logic reset;
    logic valid;
    logic [7:0] data;
    logic ready;

    //DUT VIEW
    modport DUT(
        input clk,
        input reset,
        input valid,
        input data,
        output ready
    );

    //TB VIEW
    modport TB(
        input clk,
        input ready,
        output reset,
        output valid,
        output data
    );

endinterface

//MODULE
module dut(data_if.DUT intf);

    always_ff @(posedge intf.clk) begin
        
        if(intf.reset)
            intf.ready <= 0;
        else if(intf.valid)
            intf.ready <= 1;
        else
            intf.ready <= 0;

    end

endmodule

//TESTBENCH
module tb(data_if.TB intf);

    initial begin
        
        intf.reset = 1;
        intf.valid = 0;
        intf.data = 0;

        #10;
        intf.reset = 0;

        #10;
        intf.data = 8'hA5;
        intf.valid = 1;

        #10;
        intf.valid = 0;

        #20;
        $finish;

    end

endmodule


//TOP MODULE
module top;

    data_if intf();

    dut d1(intf);
    tb t1(intf);

    initial begin
        intf.clk = 0;
    end

    always #5 intf.clk = ~intf.clk;

    initial begin
        $monitor("Time=%0t clk=%b reset=%b valid=%b data=%h ready=%b",$time, intf.clk, intf.reset, intf.valid, intf.data, intf.ready);
    end

endmodule