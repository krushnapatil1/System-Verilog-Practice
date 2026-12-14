//WITHOUT STATIC
class student;

    int count;

    function void increament();
        count++;
    endfunction

endclass

module tb;

    student s1, s2;
    initial begin
        s1 = new();
        s2 = new();

        s1.increament();
        s1.increament();
        s2.increament();

        $display("S1 count = %0d", s1.count);           //OUTPUT IS 2
        $display("S2 count = %0d", s2.count);           //OUTPUT IS 1

    end

endmodule




//WITH STATIC
class student;

    static int count = 0;

    function void increament();
        count++;
    endfunction

endclass

module tb;

    student s1, s2;
    initial begin
        s1 = new();
        s2 = new();

        s1.increament();
        s1.increament();
        s2.increament();

        $display("count = %0d", student::count);           //OUTPUT IS 3

    end

endmodule