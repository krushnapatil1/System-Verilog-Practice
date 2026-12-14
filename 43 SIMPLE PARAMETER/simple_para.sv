
module adder #(parameter WIDTH = 4)
(
    input  [WIDTH-1:0] a,
    input  [WIDTH-1:0] b,
    output [WIDTH:0] sum
);

    assign sum = a + b;

endmodule


module tb;

    wire [4:0] sum1;
    wire [8:0] sum2;

    // 4-bit adder
    adder #(.WIDTH(4)) A1 (
        .a(4'd5),
        .b(4'd3),
        .sum(sum1)
    );

    // 8-bit adder
    adder #(.WIDTH(8)) A2 (
        .a(8'd20),
        .b(8'd10),
        .sum(sum2)
    );

    initial begin

        #1;
        $display("4-bit Adder Sum = %0d", sum1);
        $display("8-bit Adder Sum = %0d", sum2);

    end

endmodule
