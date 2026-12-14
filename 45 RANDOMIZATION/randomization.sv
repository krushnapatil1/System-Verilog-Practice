class packet;

    rand bit [3:0] data1;
    randc bit [3:0] data2;

endclass

module random;

    packet p;

    initial begin
        p = new();

        repeat (15) begin

            if (!p.randomize())
                $display("Randomization Failed!");
            else
                $display("Rand Data = %0d, Randc Data = %0d", p.data1, p.data2);

        end
    end

endmodule
