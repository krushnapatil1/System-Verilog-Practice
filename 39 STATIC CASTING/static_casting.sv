module static_casting;

    real a;
    int b;

    initial begin
        a = 10.0254;
        b = int'(a);

        $display("The value of a is %0f", a);
        $display("The value of b is %0d", b);

    end

endmodule
