
class Storage #(type T = int);

    T data;

    function void display();
        $display("Data = %0d", data);
    endfunction

endclass


module type_parameter_example;

    Storage #(int) s1;
    Storage #(byte) s2;
    Storage #(bit) s3;

    initial begin

        s1 = new();
        s2 = new();
        s3 = new();

        s1.data = 100;
        s2.data = 50;
        s3.data = 1;

        $display("Integer Storage:");
        s1.display();

        $display("Byte Storage:");
        s2.display();

        $display("Bit Storage:");
        s3.display();

    end

endmodule
