class student;
    int age;
endclass

module tb;

    student s1, s2;

    initial begin

        s1 = new();
        s1.age = 25;

        s2 = new s1;
        s2.age = 20;

        $display("S1 age = %0d", s1.age);
        $display("S2 age = %0d", s2.age);

    end

endmodule